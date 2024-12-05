import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/pages/page_apropos.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:url_launcher/url_launcher.dart';

class PiedPage extends StatelessWidget {
  const PiedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double largeurEcran = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.only(top: 50),
      padding: const EdgeInsets.only(bottom: 25),
      alignment: Alignment.bottomCenter,
      height: 300, // Ajustement de la hauteur
      decoration: const BoxDecoration(color: Couleur.bleuFonce),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Première ligne avec les sections "A PROPOS", "BOUTIQUE", "BESOIN D'AIDE"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (largeurEcran > 700)
                Image.asset("assets/images/hn_tech_blanc.png", scale: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("A PROPOS", style: Texte.piedTitre(context)),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const PageAPropos()));
                      },
                      child: Text("HN Tech", style: Texte.piedNormal(context)),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const PageAPropos()));
                      },
                      child: Text("Modes de paiement",
                          style: Texte.piedNormal(context)),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("BOUTIQUE", style: Texte.piedTitre(context)),
                    InkWell(
                      onTap: () {
                        context.push('/catalogue');
                      },
                      child:
                          Text("Catalogue", style: Texte.piedNormal(context)),
                    ),
                    InkWell(
                      onTap: () {
                        context.push('/panier');
                      },
                      child: Text("Panier", style: Texte.piedNormal(context)),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("BESOIN D'AIDE", style: Texte.piedTitre(context)),
                    InkWell(
                      onTap: () async {
                        Uri adresseMail = Uri(
                            scheme: 'mailto', path: "tresordsamago@gmail.com");
                        if (await canLaunchUrl(adresseMail)) {
                          launchUrl(adresseMail);
                        } else {
                          throw Exception(
                              "Impossible d'acceder à l'adresse mail $adresseMail");
                        }
                      },
                      child: Text("Besoin d'aide",
                          style: Texte.piedNormal(context)),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text("Acheter sur HN Tech",
                          style: Texte.piedNormal(context)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Deuxième ligne avec les icônes des réseaux sociaux et logo
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Tooltip(
                message: "Notre page Facebook",
                margin: const EdgeInsets.symmetric(horizontal: 25),
                child: IconButton(
                  icon: const Icon(Icons.facebook, size: 43),
                  color: Couleur.jaune,
                  onPressed: () async {
                    Uri facebookUrl = Uri.parse(
                        "https://www.facebook.com/marketplace/profile/100064074444274/?product_id=");
                    if (await canLaunchUrl(facebookUrl)) {
                      await launchUrl(facebookUrl);
                    } else {
                      throw Exception(
                          "Impossible d'acceder à la page Facebook $facebookUrl");
                    }
                  },
                ),
              ),
              Tooltip(
                message: "Contactez-nous sur WhatsApp",
                margin: const EdgeInsets.symmetric(horizontal: 25),
                child: IconButton(
                  icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 43),
                  color: Couleur.jaune,
                  onPressed: () async {
                    Uri whatsappUrl = Uri.parse("https://wa.me/237694187562");
                    if (await canLaunchUrl(whatsappUrl)) {
                      launchUrl(whatsappUrl);
                    } else {
                      throw Exception(
                          "Impossible d'acceder à votre chaîne WhatsApp $whatsappUrl");
                    }
                  },
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(width: 2, color: Couleur.jaune),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    "assets/images/hn_tech_jaune.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          // Texte de copyright
          Container(
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: Text("© 2024 HN Tech Tous droits réservés",
                style: Texte.piedNormal(context)),
          ),
        ],
      ),
    );
  }
}
