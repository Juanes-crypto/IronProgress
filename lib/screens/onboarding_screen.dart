import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentPage = 0;
  String _selectedGoal = '';
  String _selectedTrainingType = '';

  final List<Map<String, dynamic>> _onboardingPages = [
    {
      'title': '¿QUÉ OBJETIVO TIENES?',
      'subtitle': 'Elige tu enfoque principal',
      'options': [
        {
          'title': 'HIPERTROFIA',
          'subtitle': 'Crecimiento muscular',
          'icon': Icons.fitness_center,
          'color': Colors.amber,
          'description': 'Aumento de masa muscular mediante tensión mecánica'
        },
        {
          'title': 'FUERZA',
          'subtitle': 'Potencia máxima', 
          'icon': Icons.bolt,
          'color': Colors.red,
          'description': 'Desarrollo de fuerza neural y capacidad de levantar cargas pesadas'
        },
        {
          'title': 'ESTÉTICA',
          'subtitle': 'Definición muscular',
          'icon': Icons.style,
          'color': Colors.green,
          'description': 'Enfoque en simetría, proporción y definición muscular'
        },
      ]
    },
    {
      'title': 'TIPO DE ENTRENAMIENTO',
      'subtitle': '¿Cómo quieres entrenar?',
      'options': [
        {
          'title': 'ISOMÉTRICO',
          'subtitle': 'Contracción estática',
          'icon': Icons.pause,
          'color': Colors.blue,
          'description': 'Mantenimiento de posiciones fijas. Ideal para fuerza articular'
        },
        {
          'title': 'PLIOMÉTRICO', 
          'subtitle': 'Explosividad',
          'icon': Icons.flash_on,
          'color': Colors.orange,
          'description': 'Movimientos explosivos que desarrollan potencia y velocidad'
        },
        {
          'title': 'MIXTO',
          'subtitle': 'Lo mejor de ambos',
          'icon': Icons.autorenew,
          'color': Colors.purple,
          'description': 'Combinación inteligente para desarrollo integral'
        },
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            Expanded(
              child: PageView.builder(
                itemCount: _onboardingPages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPageContent(_onboardingPages[index]);
                },
              ),
            ),
            _buildNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            _onboardingPages[_currentPage]['title'],
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),
          SizedBox(height: 10),
          Text(
            _onboardingPages[_currentPage]['subtitle'],
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageContent(Map<String, dynamic> page) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          SizedBox(height: 20),
          ...List.generate(page['options'].length, (index) {
            final option = page['options'][index];
            return _buildOptionCard(option, index);
          }),
          SizedBox(height: 40),
          _buildDescriptionSection(page),
        ],
      ),
    );
  }

  Widget _buildOptionCard(Map<String, dynamic> option, int index) {
    bool isSelected = _currentPage == 0 
        ? _selectedGoal == option['title']
        : _selectedTrainingType == option['title'];

    return GestureDetector(
      onTap: () {
        setState(() {
          if (_currentPage == 0) {
            _selectedGoal = option['title'];
          } else {
            _selectedTrainingType = option['title'];
          }
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? option['color'].withOpacity(0.2) : Color(0xFF2D2D2D),
          border: Border.all(
            color: isSelected ? option['color'] : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(option['icon'], color: option['color'], size: 30),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option['title'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    option['subtitle'],
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: option['color']),
          ],
        ),
      ),
    );
  }

  // MÉTODO CORREGIDO - SIN firstWhere
  Widget _buildDescriptionSection(Map<String, dynamic> page) {
    String description = '';
    
    if (_currentPage == 0 && _selectedGoal.isNotEmpty) {
      for (var option in page['options']) {
        if (option['title'] == _selectedGoal) {
          description = option['description'];
          break;
        }
      }
    } else if (_currentPage == 1 && _selectedTrainingType.isNotEmpty) {
      for (var option in page['options']) {
        if (option['title'] == _selectedTrainingType) {
          description = option['description'];
          break;
        }
      }
    }

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            'EXPLICACIÓN CIENTÍFICA',
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 10),
          Text(
            description.isNotEmpty ? description : 'Selecciona una opción para ver detalles',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigation() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentPage > 0)
            TextButton(
              onPressed: () {
                setState(() {
                  _currentPage--;
                });
              },
              child: Text('Atrás', style: TextStyle(color: Colors.amber)),
            )
          else
            Container(),
          
          ElevatedButton(
            onPressed: () {
              if (_currentPage < _onboardingPages.length - 1) {
                setState(() {
                  _currentPage++;
                });
              } else {
                print('Objetivo: $_selectedGoal');
                print('Tipo de entrenamiento: $_selectedTrainingType');
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: Text(
              _currentPage == _onboardingPages.length - 1 ? 'COMENZAR' : 'CONTINUAR',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}