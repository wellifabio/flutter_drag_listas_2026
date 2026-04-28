import 'package:flutter/material.dart';
import './style/colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> cards1 = [];
  List<String> cards2 = [];
  String textoCard = '';

  void addCard(String card) {
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppColors.p3,
          title: Text('Criar Card', style: TextStyle(color: AppColors.p1)),
          content: TextField(
            decoration: InputDecoration(hintText: 'Digite o conteúdo do card'),
            onChanged: (value) {
              setState(() {
                textoCard = value;
              });
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (textoCard.isNotEmpty) {
                  setState(() {
                    cards1.add(textoCard);
                  });
                }
                Navigator.of(context).pop();
              },
              child: Text(
                'OK',
                style: TextStyle(
                  color: AppColors.p1,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  Container cardWidget(String texto) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.p3,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2)),
        ],
      ),
      child: Center(
        child: Text(texto, style: TextStyle(color: AppColors.p1, fontSize: 14)),
      ),
    );
  }

  Column area01() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Área 01'),
        Container(
          width: 350,
          height: 300,
          color: AppColors.p4,
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: DragTarget<String>(
              onAcceptWithDetails: (details) {
                //Não aceitar o prórpio card
                if (cards1.contains(details.data)) {
                  return;
                }
                setState(() {
                  cards2.remove(details.data);
                  cards1.add(details.data);
                });
              },
              builder: (context, candidateData, child) {
                return Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: candidateData.isEmpty ? AppColors.p4 : AppColors.t1,
                  child: Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: [
                      for (var card in cards1)
                        Draggable<String>(
                          data: card,
                          feedback: cardWidget(card),
                          childWhenDragging: Opacity(
                            opacity: 0.5,
                            child: cardWidget(card),
                          ),
                          child: cardWidget(card),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Column area02() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Área 02'),
        Container(
          width: 350,
          height: 300,
          color: AppColors.p4,
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: DragTarget<String>(
              onAcceptWithDetails: (details) {
                //Não aceitar o prórpio card
                if (cards2.contains(details.data)) {
                  return;
                }
                setState(() {
                  cards1.remove(details.data);
                  cards2.add(details.data);
                });
              },
              builder: (context, candidateData, child) {
                return Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: candidateData.isEmpty ? AppColors.p4 : AppColors.t1,
                  child: Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: [
                      for (var card in cards2)
                        Draggable<String>(
                          data: card,
                          feedback: cardWidget(card),
                          childWhenDragging: Opacity(
                            opacity: 0.5,
                            child: cardWidget(card),
                          ),
                          child: cardWidget(card),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cards App Drag'),
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: AppColors.p4, size: 35),
            onPressed: () => addCard('Novo Card'),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child:
              //Verificar se o celular está na vertical usar column se estiver na horizontal usar row
              MediaQuery.of(context).orientation == Orientation.portrait
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    area01(),
                    ElevatedButton(
                      onPressed: () => setState(() {
                        cards1.clear();
                        cards2.clear();
                      }),
                      child: Text('Limpar Cards'),
                    ),
                    area02(),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    area01(),
                    ElevatedButton(
                      onPressed: () => setState(() {
                        cards1.clear();
                        cards2.clear();
                      }),
                      child: Text('Limpar Cards'),
                    ),
                    area02(),
                  ],
                ),
        ),
      ),
    );
  }
}
