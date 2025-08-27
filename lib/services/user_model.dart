enum ActivityState{
  sedentary,
  lightlyActive,
  moderatelyActive,
  veryActive,
  superActive
}

class User{
  final String id;
  final String userName;
  final String password;
  final String name;
  final int age;
  final String goal;
  final double weight;
  final String gender;
  final String activityState;
  final double activityFactor;
  final double height;

  const User({required this.id,required this.userName,required this.password,required this.name,required this.age,required this.goal,required this.weight,required this.gender,required this.activityState,required this.activityFactor,required this.height});
  factory User.fromJson(Map<String, dynamic> json, String id) {
     final Map<String,double> activityFactor={
      "Sedentary":1.2,
      "Lightly Active":1.375,
      "Moderately Active":1.55,
      "Very Active":1.725,
      "Super Active":1.9
    };

    return User(
        id:id,
        userName: json['userName']??'',
        password: json['password']??'',
        name: json['name']??'',
        age: json['age']??0,
        goal: json['goal']??'',
        weight: json['weight']??0,
        gender: json['gender']??'',
        activityState: json['activityState']??'',
        activityFactor: activityFactor[json['activityState']]??0,
        height:json['height']??''
      );
  }
}