
import 'package:flutter/material.dart';
import 'conversion.dart';

class MyTextWidget extends StatelessWidget {
  final String text; 
 
  const MyTextWidget({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(text,
          style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8B0A0A)
          )
      ),
    );
  }
}

class MyTextField extends StatelessWidget {
  Function(String) f; 
  String hint; 

  MyTextField({required this.hint, required this.f, super.key,});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 300.0, height: 50.0,
      child: TextField(
        style: const TextStyle(fontSize: 18.0),
        decoration: InputDecoration(
            border: const OutlineInputBorder(), hintText: hint
        ),
        onChanged: (text) { f(text);},
      ),
    );
  }
}

class UnitDropdownWidget extends StatefulWidget {
  
  const UnitDropdownWidget({required this.label, required this.units, required this.selected,
    required this.updateUnit, super.key});
  final String label; 
  final List<conversion> units;
  final conversion selected;
  final Function(conversion) updateUnit;

  @override
  State<UnitDropdownWidget> createState() => _UnitDropdownWidgetState();
}

class _UnitDropdownWidgetState extends State<UnitDropdownWidget> {
  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
        width: 150.0,
        textStyle: const TextStyle(fontSize: 14.0),
        label: Text(widget.label),
        initialSelection: widget.selected, 
        onSelected: (unit) {
          setState(() {
            widget.updateUnit(unit as conversion); 
          });
        }, 
        dropdownMenuEntries: widget.units.map<DropdownMenuEntry<conversion>>((conversion unit) {
          return DropdownMenuEntry(value: unit, label: unit.toString());
        }).toList());
  }
}

class CategoryButton extends StatelessWidget {

  final String name;
  final IconData icon;
  final bool selected; 
  final Function(String) selectCategory; 

  const CategoryButton({required this.name, required this.icon, required this.selected,
    required this.selectCategory, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () { selectCategory(name); },
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? const Color(0xFF5E0606) : const Color(0xFF8B0A0A),
        foregroundColor: Colors.white,
        fixedSize: const Size(150.0, 75.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30),
          Text(name, style: const TextStyle(fontSize: 16.0)),
        ],
      ),
    );
  }
}
