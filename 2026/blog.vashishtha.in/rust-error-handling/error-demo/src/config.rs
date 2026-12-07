use std::{path::{Path, PathBuf}, fs::File, io::Read, fmt::Display};
use serde::Deserialize;

#[derive(Debug, Deserialize, PartialEq, Eq)]
pub struct Config {
    pub name: String,
}

pub struct ConfigError {
    path: PathBuf,
    err: ConfigErrorType
}

#[derive(Debug)]
enum ConfigErrorType {
    FileError(std::io::Error),
    DeserializeError(serde_json::Error)
}

impl From<serde_json::Error> for ConfigErrorType {
    fn from(e: serde_json::Error) -> Self {
        Self::DeserializeError(e)
    }
}

impl From<std::io::Error> for ConfigErrorType {
    fn from(e: std::io::Error) -> ConfigErrorType {
        ConfigErrorType::FileError(e)
    }
}

// Forward to display implementation
impl std::fmt::Debug for ConfigError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        <ConfigError as Display>::fmt(self, f)
    }
}

impl Display for ConfigError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match &self.err {
            ConfigErrorType::FileError(e) => f.write_fmt(format_args!("could not open file {:?} due to error {:?}", self.path, e)),
            ConfigErrorType::DeserializeError(e) => f.write_fmt(format_args!("could not deserialize file contents due to error {:?}", e)),
        }
    }
}

impl std::error::Error for ConfigError {
    fn source(&self) -> Option<&(dyn std::error::Error + 'static)> {
        let err: &(dyn std::error::Error + 'static) = match &self.err {
            ConfigErrorType::FileError(f) => f,
            ConfigErrorType::DeserializeError(d) => d
        };
        Some(err)
    }
}

fn read_file (path: &Path) -> Result<Vec<u8>, std::io::Error> {
    let mut f = File::open(&path)?;
    let mut buf = Vec::new();
    f.read_to_end(&mut buf)?;
    Ok(buf)
}

pub fn config_file (path: &Path) -> Result<Config, ConfigError> {
    let construct_config_error = |err| ConfigError {path: path.to_path_buf(), err};

    let buf = read_file(path).map_err(|e| e.into()).map_err(construct_config_error)?;
    let conf = serde_json::from_slice(&buf).map_err(Into::into).map_err(construct_config_error)?;
    Ok(conf)
}

#[cfg(test)]
mod test {
    use crate::config::*;

    #[test]
    fn test_get_config () {
        let test_file = testfile::from(r#"{"name": "a name"}"#);
        assert_eq!(config_file(test_file.as_ref()).unwrap(), Config {name: "a name".to_string()});
    }
}