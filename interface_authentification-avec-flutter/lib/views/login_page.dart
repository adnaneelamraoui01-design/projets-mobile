import 'package:flutter/material.dart';
import '../models/user.dart';

class LoginPage extends StatefulWidget{
  final void Function(User user) onLogin;

  const LoginPage({super.key,required this.onLogin});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
  class _LoginPageState extends State<LoginPage>{
  // Clé unique pour contrôler et déclencher la validation de l'ensemble du Form
  final _formKey=GlobalKey<FormState>();
  //controleur 3la dikxi li mktob email pass bla bla
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  //wax mdp w=masque wla la
  bool _obscurePassword=true;

  //wax l email est bien saisir ou non
  static final RegExp _emailRegex =RegExp(
    r'^[\w.]+@[\w]+\.[a-zA-Z]{2,}$',
  );
  @override
    void dispose(){
    //libere la ram lorsque les controlleur sont detruits
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();

  }
  //valide le formulaire et cree l objet
  void _submit(){
    // Exécute tous les "validator" des TextFormField
    if(_formKey.currentState!.validate()){
      final user=User(
        id:DateTime.now().millisecondsSinceEpoch.toString(),//Il sert à identifier un utilisateur de manière unique erxe "12982982798"
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        passworrd: _passwordController.text,
        creatdAT: DateTime.now(),
      );
      widget.onLogin(user);// user vers homepage
      Navigator.pop(context);//ferme le draw
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title: const Text('Connexion')), // Barre supérieure de la page,
      body:Padding(
          padding:const EdgeInsets.all(16),
          child: Form(
              key:_formKey,
              child: ListView(
                children: [
                  //champs nom
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nom',
                      prefixIcon: Icon(Icons.person)
                    ),
                    validator: (value){
                      //vcerifei que le champs n est pas vide
                      if(value==null ||value.trim().isEmpty){
                        return 'Le nom est obligatoir';
                      }
                      //verifie la valeur minimal de 2 cara
                      if(value.trim().length<2){
                        return 'le nom doit avoir au minimum deux caractere';
                      }
                      return null;//le champsest valide
                    },
                  ),
                  const SizedBox(height: 16),
                  //champs email
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email)
                    ),
                    keyboardType: TextInputType.emailAddress,//text adapte aux email
                    validator: (value){
                      //si l 'email n est pas tape
                      if(value==null ||value.trim().isEmpty){
                        return 'veuillez ecrire votre email';
                      }
                      // si l email ne respecte la forme adequat
                      if(!_emailRegex.hasMatch(value.trim())){
                        return 'mauvaise forme';
                      }
                      return null; //omor mdbota

                    },
                  ),
                  const SizedBox(height: 16),
                  //champs mdps
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration:  InputDecoration(
                      labelText: 'Mot de passe',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                          icon:Icon(
                            _obscurePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                      ),
                        onPressed: (){
                          // Inverse _obscurePassword et redessine le widget
                          setState(()=>_obscurePassword=!_obscurePassword);
                        },
                    ),
                    ),
                    //l3wina dial affiche ou masque
                    validator: (value){
                      //mdp est renseigne
                      if(value==null||value.isEmpty){
                        return 'veuillez saisir le mot de passe';
                      }
                      //verifie la longueur minimal
                      if(value.length<6){
                        return 'minimum de 6 caractere';
                      }
                      return null;//omor mdbotaaa
                    },
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: ElevatedButton(onPressed: _submit, child: const Text('Se Connecter')),
                  ),
                ],
              ),
              ),
      ),
    );
  }


  }
