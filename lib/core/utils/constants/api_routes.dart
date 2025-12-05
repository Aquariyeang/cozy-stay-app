class ApiRoute {
  static String getCarousel = "/carousel";
  static String getAllProvinces = "/province";
  static String getAllCategories = "/category";
  static String getHotelByProvinceId(int id) => "/hotel/province/${id}";
  static String getAllRoomTypesByHotelId(int id) => "/hotel/${id}/room-type";
  static String getRoomTypeDetail(int id) => "/hotel/room-type/${id}";
  static String checkAvailability = "/check-availability";
  static String createBooking = "/booking";
  static String getBookingHistory = "/booking/history";
  static String getBookingDetail(int bookingId) => "/booking/${bookingId}";
}
