class ApiRoute {
  static String login = "/login";
  static String sendOtpLogin = "/auth/send-otp-login";
  static String verifyOtp = "/auth/verify-otp";
  static String register = "/register";
  static String logout = "/logout";
  static String getUserDetail = "/user";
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
  static String createPayment(int bookingId) => "/paypal/create/${bookingId}";
  static String checkingPaymentStatus(int bookingId) =>
      "/paypal/checking-payment-status/${bookingId}";
  static String checkout(int bookingId) => "/checkout/${bookingId}";
  static String verifyTransaction(int bookingId) => "/verify/${bookingId}";
}
