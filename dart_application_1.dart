void main() {
  var students = ["Милованов", "Нуждин", "Захарчев", "Калинин", "Степин", "Кинзагулов"];
  var subjects = ["Математика", "Физика", "Информатика", "История"];

  var g = [
    [5,4,5,3],
    [4,4,3,4],
    [3,5,4,3],
    [5,5,5,4],
    [4,3,4,4],
    [5,4,4,5]
  ];

  print("Студенты:");
  for (int i=0;i<students.length;i++){
    print("${i+1}. ${students[i]}");
  }

  print("\nПредметы:");
  for (int i=0;i<subjects.length;i++){
    print("${i+1}. ${subjects[i]}");
  }

  print("\nОценки:");
  for (int i=0;i<students.length;i++){
    for (int j=0;j<subjects.length;j++){
      print("${students[i]} - ${subjects[j]}: ${g[i][j]}");
    }
  }

  print("\nСредний по предметам:");
  for (int j=0;j<subjects.length;j++){
    int s=0;
    for (int i=0;i<students.length;i++){
      s+=g[i][j];
    }
    print("${subjects[j]}: ${s/students.length}");
  }

  print("\nСредний студентов:");
  List avg=[];
  for (int i=0;i<students.length;i++){
    int s=0;
    for (int j=0;j<subjects.length;j++){
      s+=g[i][j];
    }
    double a=s/subjects.length;
    avg.add(a);
    print("${students[i]}: $a");
  }

  double best=avg[0];
  String bestName=students[0];
  for (int i=1;i<avg.length;i++){
    if(avg[i]>best){
      best=avg[i];
      bestName=students[i];
    }
  }
  print("\nЛучший студент: $bestName ($best)");

  double min=10;
  String worst="";
  for (int j=0;j<subjects.length;j++){
    int s=0;
    for (int i=0;i<students.length;i++){
      s+=g[i][j];
    }
    double a=s/students.length;
    if(a<min){
      min=a;
      worst=subjects[j];
    }
  }
  print("\nСамый низкий предмет: $worst ($min)");

  int sum=0;
  int n=0;
  for (var r in g){
    for (var x in r){
      sum+=x;
      n++;
    }
  }
  print("\nОбщий средний балл: ${sum/n}");

  print("\nБез двоек:");
  for (int i=0;i<students.length;i++){
    if(!g[i].contains(2)){
      print(students[i]);
    }
  }

  print("\nВсе оценки ниже 4:");
  for (int i=0;i<students.length;i++){
    bool ok=true;
    for (var x in g[i]){
      if(x<4) ok=false;
    }
    if(ok) print(students[i]);
  }

  print("\nКоличество предметов: ${subjects.length}");
}