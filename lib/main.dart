import 'package:finsync/view/features/auth/login_view.dart';
import 'package:finsync/firebase_options.dart';
import 'package:finsync/viewmodels/accounting_viewmodel.dart';
import 'package:finsync/viewmodels/auth_viewmodel.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:finsync/viewmodels/offer_viewModel.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';
import 'package:finsync/data/services/imvoice_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/locale_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const AppProviders());
}

class AppProviders extends StatelessWidget {
  const AppProviders({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        /// ===== Services =====
        Provider<InvoiceService>(create: (_) => InvoiceService()),

        /// ===== ViewModels =====
        ChangeNotifierProvider(create: (_) => LocaleViewModel()),

        ChangeNotifierProvider(create: (_) => ProductViewmodel()),

        ChangeNotifierProvider(create: (_) => AuthViewmodel()),
        ChangeNotifierProvider(create: (_) => AccountingViewmodel()),
        ChangeNotifierProvider(create: (_) => OfferViewmodel()),
        ChangeNotifierProvider(
          create: (context) => InvoiceViewModel(
            service: context.read<InvoiceService>(),
            products: context.read<ProductViewmodel>(),
            offers: context.read<OfferViewmodel>() ,
          ),
        ),
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginView(),
    );
  }
}


