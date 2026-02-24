class BaseUrl {
  // Karena kamu pakai CHROME, gunakan localhost
  static String baseUrl = "http://localhost/produk_api"; 
  
  static String list = "$baseUrl/list.php";
  static String create = "$baseUrl/create.php"; 
  static String update = "$baseUrl/update.php";
  static String delete = "$baseUrl/delete.php";
  
  static String imagePath = "$baseUrl/uploads/";
}