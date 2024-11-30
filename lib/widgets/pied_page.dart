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
        height: 250,
        decoration: const BoxDecoration(color: Couleur.bleuFonce),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                largeurEcran > 700
                    ? Image.asset("assets/images/HN_Tech.png", scale: 10)
                    : const SizedBox(width: 0.0),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("A PROPOS",
                        style: Texte.piedTitre
                            .copyWith(fontSize: 11 + largeurEcran * 0.004)),
                    InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const PageAPropos()));
                        },
                        child: Text("HN Tech",
                            style: Texte.piedNormal.copyWith(
                                fontSize: 10 + largeurEcran * 0.004))),
                    InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const PageAPropos()));
                        },
                        child: Text("Modes de paiement",
                            style: Texte.piedNormal.copyWith(
                                fontSize: 10 + largeurEcran * 0.004))),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("BOUTIQUE",
                        style: Texte.piedTitre
                            .copyWith(fontSize: 11 + largeurEcran * 0.004)),
                    InkWell(
                        onTap: () {
                          context.push('/catalogue');
                        },
                        child: Text("Catalogue",
                            style: Texte.piedNormal.copyWith(
                                fontSize: 10 + largeurEcran * 0.004))),
                    InkWell(
                        onTap: () {
                          context.push('/panier');
                        },
                        child: Text("Panier",
                            style: Texte.piedNormal.copyWith(
                                fontSize: 10 + largeurEcran * 0.004))),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("BESOIN D'AIDE",
                        style: Texte.piedTitre
                            .copyWith(fontSize: 11 + largeurEcran * 0.004)),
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
                          style: Texte.piedNormal
                              .copyWith(fontSize: 10 + largeurEcran * 0.004)),
                    ),
                    InkWell(
                      onTap: () async {},
                      child: Text("Acheter sur HN Tech",
                          style: Texte.piedNormal
                              .copyWith(fontSize: 10 + largeurEcran * 0.004)),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Tooltip(
                  message: "Notre page facebook",
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  child: IconButton(
                    icon: const Icon(Icons.facebook, size: 43),
                    color: Couleur.jaune,
                    onPressed: () async {
                      Uri facebookUrl = Uri.parse(
                          "https://www.facebook.com/profile.php?id=61558074661962&mibextid=rS40aB7S9Ucbxw6v");
                      if (await canLaunchUrl((facebookUrl))) {
                        await launchUrl((facebookUrl));
                      } else {
                        throw Exception(
                            "Impossible d'acceder à la page facebook $facebookUrl");
                      }
                    },
                  ),
                ),
                Tooltip(
                  message: "Contatactez noussur WhatsApp",
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  child: IconButton(
                    icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 43),
                    color: Couleur.jaune,
                    onPressed: () async {
                      Uri whatsappUrl = Uri.parse(
                          "https://whatsapp.com/channel/0029VaVEzt2Id7nG3dJt8F37");
                      if (await canLaunchUrl(whatsappUrl)) {
                        launchUrl(whatsappUrl);
                      } else {
                        throw Exception(
                            "Impossible d'acceder à votre chaîne Whatsapp $whatsappUrl");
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
                        shape: BoxShape.circle),
                    child: Image.asset(
                      "assets/images/HN_Tech.png",
                    ),
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              child: const Text(
                "© 2024 HN Tech Tous droits reservé",
                style: Texte.piedNormal,
              ),
            )
          ],
        ));
  }
}
