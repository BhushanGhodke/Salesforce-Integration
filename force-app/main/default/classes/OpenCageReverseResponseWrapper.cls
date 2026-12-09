public class OpenCageReverseResponseWrapper{
	public results[] results;

	public class results {
		public components components;
		public geometry geometry;
	}
	public class components {
		public String city;	
		public String continent;	
		public String country;	
		public String country_code;	
		public String coworking_space;	
		public String house_number;
		public String neighbourhood;	
		public String political_union;
		public String postcode;	
		public String quarter;	
		public String road;	
		public String state;	
		public String state_code;	
		public String suburb;	
	}
	public class geometry {
		public Double lat;	
		public Double lng;	
	}
}