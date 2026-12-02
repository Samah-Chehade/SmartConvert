//import 'package:flutter/material.dart';
class conversion{
String name="";
double fac;

conversion(this.name,this.fac);
@override
  String toString() {
    return name;
  }
List<String> cataegories=["Length","Time","Weight","Temperature"];
 
 static List<conversion> lengthConversion=[
  conversion("Centimeter", 0.01),
conversion("Meters", 1),
conversion("KiloMeters", 1000),
conversion("Miles", 1609.34)];

 static List<conversion> timeConversion=[
  conversion("Seconds", 1),
  conversion("Minutes", 60),
  conversion("Hours", 3600)];

static List<conversion> weightConversion=[
  conversion("Grams", 0.001),
  conversion("Kilometers", 1)];

static List<conversion> tempConversion=[
conversion("Celsius", 1),
conversion("Fahrenheit", 1),
conversion("Kelvin", 1)];


List<conversion> getConversion(String cataegories){
  this.cataegories;
if(cataegories=="Length"){
  return lengthConversion;}//leng
 if(cataegories=="Weight"){
  return weightConversion;}//weightt
 if(cataegories=="Temperature"){
  return tempConversion;
}
return timeConversion;
}//hyde getcateg

double convertTemp(double  value, String from,String to){
double celsius=value;
///mn Fahren or Kelvin to Celsius
if(from=="Fahrenheit"){
  celsius=(value-32)/1.8;
}else if(from=="Kelvin"){
  celsius=value-273.15;}
  ///mn celsius to k or fahr
  if(to=="Fahrenheit"){
    return celsius*1.8+32;}
if(to=="Kelvin"){
  return celsius+273.15;}
return celsius;
}//conv T



 String convert(double value,conversion from, conversion to,String category){
double result;
if(category=="Temperature"){
  result=convertTemp(value,from.name,to.name);}
else{
  result=value*from.fac/to.fac;}//elsee
 return '$result ${to.name}';}//convertt



}//hyda class