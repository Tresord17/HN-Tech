import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hn_tech/contenu/mes_categories.dart';
import 'package:hn_tech/widgets/bouttons.dart';
import 'package:hn_tech/widgets/search_bar.dart';
import 'package:hn_tech/widgets/style.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Appbar extends StatelessWidget implements PreferredSizeWidget {
  const Appbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(128);

  @override
  Widget build(BuildContext context) {
    double largeurEcran = MediaQuery.of(context).size.width;

    // Récupérer l'utilisateur actuellement connecté
    final User? user = FirebaseAuth.instance.currentUser;

    return PreferredSize(
      preferredSize: preferredSize,
      child: Column(
        children: [
          Container(
            height: 92,
            color: Couleur.bleu,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Button Menu
                Tooltip(
                  message: "Voir le menu",
                  child: IconButton(
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    icon: Icon(
                      Icons.menu,
                      size: 24 + largeurEcran * 0.0125,
                    ),
                    highlightColor: Couleur.bleuClair,
                  ),
                ),
                largeurEcran <= 600 || largeurEcran > 800
                    ? Container(
                        margin: EdgeInsets.only(left: 0),
                        height: 36 + largeurEcran * 0.01,
                        width: 36 + largeurEcran * 0.01,
                        child: Image.asset(
                          "assets/images/hn_tech_blanc.png",
                        ),
                      )
                    : SizedBox(),
                // Button Catalogue
                TextButton.icon(
                  onPressed: () {
                    context.push('/catalogue');
                  },
                  label: (largeurEcran <= 600 && largeurEcran > 380) ||
                          largeurEcran > 700
                      ? Text("Catalogue", style: Texte.entete(context))
                      : SizedBox(),
                  icon: Icon(Icons.shop_2),
                  style: ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(Couleur.bleuClair),
                      iconSize:
                          WidgetStatePropertyAll(20 + largeurEcran * 0.01)),
                ),
                // Barre de recherche
                largeurEcran > 600 ? Searchbar() : SizedBox(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ThemeIcon(),
                    // Affichage de l'email si l'utilisateur est connecté
<<<<<<< HEAD
                    user != null
                        ? Text(
                            user.email ?? "Email non disponible",
                            style: TextStyle(
                                color: Colors.white, fontSize: 16),
                          )
                        : PopupMenuButton<String>(
                            position: PopupMenuPosition.under,
                            icon: Icon(Icons.person),
                            onSelected: (value) {
                              if (value == 'logout') {
                                FirebaseAuth.instance.signOut();
                                context.push('/login');
                              } else if (value == 'profile') {
                                context.push('/profile');
                              }
                              else if(value =='login'){
                                context.push('/login');
                              }

                            },
                            itemBuilder: (BuildContext context) => [
                              PopupMenuItem<String>(
                                value: 'profile',
                                child: Text('Mes informations'),
                              ),
                              PopupMenuItem<String>(
                                value: 'logout',
                                child: Text('Se déconnecter'),
                              ),
                              PopupMenuItem<String>(
                                value: 'login',
                                child: Text('Se connecter'),
                              ),
                            ],
                          ),
=======

                    PopupMenuButton<String>(
                      tooltip: user != null ? user.email : "Se connecter",
                      position: PopupMenuPosition.under,
                      icon: Icon(Icons.person,
                          color: user != null ? Couleur.jaune : Colors.white),
                      onSelected: (value) {
                        if (value == 'logout') {
                          FirebaseAuth.instance.signOut();
                          context.push('/login');
                        } else if (value == 'profile') {
                          context.push('/profile');
                        }
                      },
                      itemBuilder: (BuildContext context) => [
                        PopupMenuItem<String>(
                          value: 'profile',
                          child: Text('Mes informations'),
                        ),
                        PopupMenuItem<String>(
                          value: 'logout',
                          child: Text('Se déconnecter'),
                        ),
                        PopupMenuItem<String>(
                          value: 'login',
                          child: Text('Se connecter'),
                        ),
                      ],
                    ),
>>>>>>> 8ddb00c331d3544ce92c1bc76ea901b9083fb344
                    BouttonPanier(),
                  ],
                ),
              ],
            ),
          ),
          largeurEcran > 600
              ? Container(
                  height: 36,
                  color: Couleur.bleuFonce,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Categories",
                        style: Texte.entete(context),
                      ),
                      SizedBox(
                        width: largeurEcran * 0.75,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, int index) {
                            final categorie = categories[index];
                            return TextButton(
                                onPressed: () {
                                  context.push(
                                      '/categorie/${(categorie.nom.toLowerCase().replaceAll(" ", "_"))}',
                                      extra: categorie);
                                },
                                style: ButtonStyle(
                                    overlayColor: WidgetStatePropertyAll(
                                        Couleur.bleuClair)),
                                child: Text(
                                  categorie.nom,
                                  style: Texte.entete(context),
                                ));
                          },
                          separatorBuilder: (context, index) => SizedBox(
                            width: 40,
                          ),
                          itemCount: categories.length,
                        ),
                      )
                    ],
                  ),
                )
              : SizedBox(height: 32, child: Searchbar()),
        ],
      ),
    );
  }
}
