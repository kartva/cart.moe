use error_demo::config::config_file;

fn main () {
	let conf = config_file("config.json".as_ref()).unwrap();
	println!("{}", conf.name);
}