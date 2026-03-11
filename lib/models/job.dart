class Job {
  String company;
  String role;
  String status;

  Job({required this.company, required this.role, required this.status});

  //Convert a Job object into a Map(to be turned into JSON)
  Map<String, dynamic> toJson() => {
    'company': company,
    'role': role,
    'status': status,
  };

  //Create a Job object from a Map (coming from JSON)
  factory Job.fromJson(Map<String, dynamic> json) => Job(
    company: json['company'], 
    role:json['role'],
    status: json['status'],
  );
}
