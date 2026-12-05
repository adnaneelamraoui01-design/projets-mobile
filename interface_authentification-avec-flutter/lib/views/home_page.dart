import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class  _HomePageState extends State <HomePage>{
bool _isAuthenticated = false;
User?_currentUser;
//call back pass a login pâgea
void _onLogin(User user){
  setState(() {
    _currentUser=user;
    _isAuthenticated=true;
  });
}
//deconnexion
void _logout() {
  setState(() {
    _currentUser = null;
    _isAuthenticated = false;
  });
  Navigator.pop(context); //ferme le draw
}
  //navigation vers login page a partir de drawer
  void _goToLogin() {
    Navigator.pop(context); //ferme d abord le dreaw
    Navigator.push(
      context, MaterialPageRoute(
      builder: (_) => LoginPage(onLogin: _onLogin),
    ),
    );
  }

  //le contenu de dra si l utilisazteur est connecte ou non
  Widget _buildDrawer(){
    //si l utilisateur est connecte
    if(_isAuthenticated && _currentUser!=null){
      final user=_currentUser!;
      return Drawer(
        child: ListView(
          padding: EdgeInsets.zero, //colle l en tete en haut de l ecran
          children: [
            //en tete de prfile avec les infos princpial
            UserAccountsDrawerHeader(
              accountName: Text(user.name),
              accountEmail: Text(user.email),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  user.getInitials(),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
            //option pour se deconnecterrr
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('logout'),
              onTap: _logout,
            )
          ],
        ),
      );
    }
    //si l utilisateur n est pas connecte deuxcieme condition
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blueAccent),
            child: const Align(
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white,fontSize: 24),
              ),
            ),
          ),
          //option page connexion
          ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Login'),
            onTap: _goToLogin,
          ),
        ],
      ),
    );
    }
    @override
  Widget build(BuildContext context){
      return Scaffold(
          appBar: AppBar(
            title: const Text('Acceuil'),
          ),
        drawer: _buildDrawer(),
        body: Center(
          //si je siios connecte ou nn
          child: Text(
            _isAuthenticated
                ? 'Bienvenue, ${_currentUser!.name} !'
                : 'Vous n\'êtes pas connecté.',

          ),

        ),
      );
    }
  }



