
public class AddressBatchWrapper{
	public String status;	
	public String message;	
	public Data data;
	public class Data {
		public Results[] results;
	}
	public  class Results {
		public VerifiedAddress verifiedAddress;
	}
	public class VerifiedAddress {
		public String line1;	
		public String city;	
		public String postalOrZip;	
		public String provinceOrState;	
		public String provinceOrStateName;	
		public String country;	
		public String countryName;	
		public String zipPlus4;	
		public String status;	
		public Map<String,Object> errors;
	}

}