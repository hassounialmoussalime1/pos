import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/view/features/services/widgets/imvoice%20dialog%20widgets/imvoice_dialog_footer.dart';
import 'package:finsync/view/features/services/widgets/imvoice%20dialog%20widgets/imvoice_dialog_header.dart';
import 'package:finsync/view/features/services/widgets/imvoice%20dialog%20widgets/imvoice_imput_Section.dart';
import 'package:finsync/view/features/services/widgets/imvoice%20dialog%20widgets/imvoice_table_section.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ================= MAIN DIALOG =================
class ImvoiceDialog extends StatefulWidget {
  const ImvoiceDialog({super.key});

  @override
  State<ImvoiceDialog> createState() => _ImvoiceDialogState();
}

class _ImvoiceDialogState extends State<ImvoiceDialog> {
  @override
  Widget build(BuildContext context) {
    final invoiceMv = Provider.of<InvoiceViewModel>(context);

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 1100,
        height: 650,
        child: invoiceMv.isloading
            ? Center(child: CircularProgressIndicator(color: AppColors.primary))
            : Column(
                children: [
                  InvoiceHeader(),
                  const Divider(height: 1, thickness: 1),
                  ImvoiceImputSection(),
                  const Divider(height: 1, thickness: 1),
                  Expanded(child: InvoiceTable()),
                  const Divider(height: 1, thickness: 1),
                  InvoiceFooter(),
                ],
              ),
      ),
    );
  }
}
