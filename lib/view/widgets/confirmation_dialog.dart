import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/view/widgets/vertical_space.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final Function onConfirm;
  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final invoiceVM = Provider.of<InvoiceViewModel>(context);
    return Dialog(
      backgroundColor: Colors.white,
      child: Container(
        height: 200,
        width: 300,
        padding: EdgeInsets.all(20),
        child: invoiceVM.isloading
            ? Center(child: CircularProgressIndicator(color: AppColors.primary))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  VerticalSpace(height: 20),
                  Text(
                    'Are you sure about returning this invoice?',
                    style: TextStyle(fontSize: 15),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        child: Text(
                          'cancel',
                          style: TextStyle(color: Colors.red, fontSize: 15),
                        ),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () async {
                          await onConfirm();
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'confirm',
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
