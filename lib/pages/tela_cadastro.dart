import 'package:flutter/material.dart';
import 'tela_home.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaCadastro> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController senhaController2 = TextEditingController();

  String mensagemErro = '';

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.account_box,
                size: 80,
                color: Colors.blue
              ),
              const SizedBox(height: 20),
              const Text(
                'Criar Conta',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Digite seu nome.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: nomeController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  hintText: 'Digite seu nome',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                ),
              TextField(
                controller: emailController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'Digite seu email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                ),
              TextField(
                controller: senhaController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  hintText: 'Digite sua senha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              TextField(
                controller: senhaController2,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  hintText: 'Confirme sua senha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              
              const SizedBox(height: 15),
              Text(
                mensagemErro,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  String nome = nomeController.text;
                  String email = emailController.text;
                  String senha = senhaController.text;
                  String senha2 = senhaController2.text;

                  if (!email.contains('@')) {
                    setState(() {
                      mensagemErro = 'Digite um email válido';
                    });
                  }else if (email.isEmpty) {
                    setState(() {
                      mensagemErro = 'Digite seu email';
                    });
                  }else if (nome.isEmpty) {
                    setState(() {
                      mensagemErro = 'Digite seu nome';
                    });
                  }else if (senha != senha2) {
                    setState(() {
                      mensagemErro = 'As senhas não são iguais';
                    });
                  } else if (senha.length < 6) {
                    setState(() {
                      mensagemErro = 'A senha precisa ter pelo menos 6 caracteres';
                    });
                  } 
                  else if (senha.isEmpty) {
                    setState(() {
                      mensagemErro = 'Digite sua senha';
                    });
                  } else {
                      setState(() {
                      mensagemErro = 'Cadastro realizado com sucesso!';
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaRevisao(),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.app_registration),
                label: const Text('Cadastrar'),
              ),
            ],
          ),
          ) 
      ),
    );
  }
}