// ignore: file_names
String handleDateNow() {
  int day = DateTime.now().day;
  int month = DateTime.now().month;
  int year = DateTime.now().year;
  return '$day/$month/$year';
}

String handleTime(DateTime date) {
  int hour = date.hour;
  int minute = date.minute;
  int handleHours = 0;
  String time = hour >= 12 ? 'PM' : 'AM';
  String finalHour = '';
  String finalMinute;
  if (hour > 12) {
    handleHours = hour - 12;
  } else {
    handleHours = hour;
  }
  if (hour < 10) {
    finalHour = '0$handleHours';
  } else {
    finalHour = '$handleHours';
  }
  if (minute < 10) {
    finalMinute = '0$minute';
  } else {
    finalMinute = '$minute';
  }
  String finalTime = '$finalHour:$finalMinute $time';
  return finalTime;
}
