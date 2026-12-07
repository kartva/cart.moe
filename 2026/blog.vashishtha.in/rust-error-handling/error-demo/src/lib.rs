pub mod config;

#[cfg(test)]
mod test {
	use std::{path::Path, fs::File, error::Error, io::ErrorKind};

	type Result<T> = std::result::Result<T, Box<dyn Error>>;

	#[test]
	pub fn call_read_file () {
		let err = read_file("path-that-doesnt-exist".as_ref());
		if let Err(e) = err {
			let io_err: Box<std::io::Error> = e.downcast().unwrap();
			if matches!(io_err.kind(), ErrorKind::NotFound) {
				eprintln!("File not found!");
			}
		}
	}
	
	fn read_file(path: &Path) -> Result<File> {
		Ok(File::open(path)?)
	}
}