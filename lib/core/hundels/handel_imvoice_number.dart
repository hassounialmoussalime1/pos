String handelInvoiceNumber(int nb) {
  String count = '';
  if (nb < 10) {
    count = '000$nb';
  } else if (nb < 100) {
    count = '00$nb';
  } else if (nb < 1000) {
    count = '0$nb';
  } else {
    count = '$nb';
  }
  return 'TX$count';
}
