
import 'package:flutter/material.dart';
import 'conversion.dart';
import 'my_text_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _category = 'Time'; 
  conversion _data=conversion("", 1);
  List<conversion> _units = conversion.timeConversion; 
  conversion _fromUnit = conversion.timeConversion[0]; 
  conversion _toUnit = conversion.timeConversion[1]; 
  String _value = ''; 
  String _text = ''; 


  void selectCategory(String category) {

    setState(() {
      _category = category;
      _units = _data.getConversion(category);
      _fromUnit = _units[0];
      _toUnit = _units[1];
      _text = '';
    });
  }


  void updateValue(String value) {
    _value = value;
  }

  void updateFrom(conversion unit) {
    setState(() {
      _fromUnit = unit;
    });
  }

  void updateTo(conversion unit) {
    setState(() {
      _toUnit = unit;
    });
  }

  void updateText() {
   
    setState(() {
      if (_value.trim() == '') {
        _text = 'Please enter a value';
      }
      else {
        
        double? number = double.tryParse(_value.trim());
        if (number == null) {
          _text = 'Please enter a valid number';
        }
        else {
          _text = _data.convert(number, _fromUnit, _toUnit, _category);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFFBF1E6),
        appBar: AppBar(
          title: const Text('SmartConvert'),
          centerTitle: true,
          backgroundColor: const Color(0xFF8B0A0A),
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView( child: Center(

            child: Column(children: [
              const SizedBox(height: 20.0),
              const MyTextWidget(text: 'Select Category'),
              const SizedBox(height: 15.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CategoryButton(name: 'Time', icon: Icons.access_time,
                      selected: _category == 'Time', selectCategory: selectCategory),
                  const SizedBox(width: 10.0),
                  CategoryButton(name: 'Length', icon: Icons.straighten,
                      selected: _category == 'Length', selectCategory: selectCategory),
                ]),
              const SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CategoryButton(name: 'Weight', icon: Icons.scale,
                      selected: _category == 'Weight', selectCategory: selectCategory),
                  const SizedBox(width: 10.0),
                  CategoryButton(name: 'Temperature', icon: Icons.thermostat,
                      selected: _category == 'Temperature', selectCategory: selectCategory),
                ]),
              const SizedBox(height: 20.0),
        
              Container(
                width: 340.0,
                color: Colors.white,
                padding: const EdgeInsets.all(10.0),
                child: Column(children: [
                  MyTextWidget(text: '$_category Conversion'),
                  const SizedBox(height: 20.0),
                  MyTextField(f: updateValue, hint: 'Enter value'),
                  const SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      
                      UnitDropdownWidget(key: UniqueKey(), label: 'From', units: _units,
                          selected: _fromUnit, updateUnit: updateFrom),
                      const SizedBox(width: 10.0),
                      UnitDropdownWidget(key: UniqueKey(), label: 'To', units: _units,
                          selected: _toUnit, updateUnit: updateTo),
                    ]),
                  const SizedBox(height: 20.0),
                  ElevatedButton(onPressed: () {updateText();},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B0A0A),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Convert', style: TextStyle(fontSize: 24.0),)),
                  const SizedBox(height: 20.0),
                 
                  Container(
                    width: 300.0,
                    color: const Color(0xFFF6E1E1),
                    padding: const EdgeInsets.all(15.0),
                    child: Text(_text == '' ? 'Result' : _text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold,
                            color: Color(0xFF8B0A0A))),
                  ),
                  const SizedBox(height: 10.0),
                ]),
              ),
              const SizedBox(height: 20.0),
            ])),
        ));
  }
}
