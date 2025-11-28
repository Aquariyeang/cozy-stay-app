class ApiRoute {
  static String getCarousel = "/carousel";
  static String getAllProvinces = "/province";
  static String getAllCategories = "/category";
  static String getHotelByProvinceId = "/hotel/province";
  static String getAllRoomTypesByHotelId(int id) => "/hotel/${id}/room-type";
}
