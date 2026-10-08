#include <iostream>
using namespace std;

// Base Class 1
class Doctor
{
protected:
    int doctorId;
    string doctorName;
    string specialization;

public:
    // Parameterized Constructor
    Doctor(int id, string name, string spec)
    {
        doctorId = id;
        doctorName = name;
        specialization = spec;
    }
};

// Base Class 2
class Patient
{
protected:
    int patientId;
    string patientName;
    string disease;

public:
    // Parameterized Constructor
    Patient(int id, string name, string dis)
    {
        patientId = id;
        patientName = name;
        disease = dis;
    }
};

// Derived Class
class MedicalRecord : public Doctor, public Patient
{
private:
    float consultationFee;

public:
    // Parameterized Constructor
    MedicalRecord(int did, string dname, string spec,
                  int pid, string pname, string dis,
                  float fee)
        : Doctor(did, dname, spec),
          Patient(pid, pname, dis)
    {
        consultationFee = fee;
    }

    // Display Function
    void display()
    {
        cout << "\n===== Medical Record =====" << endl;

        cout << "Doctor ID        : " << doctorId << endl;
        cout << "Doctor Name      : " << doctorName << endl;
        cout << "Specialization   : " << specialization << endl;

        cout << "Patient ID       : " << patientId << endl;
        cout << "Patient Name     : " << patientName << endl;
        cout << "Disease          : " << disease << endl;

        cout << "Consultation Fee : " << consultationFee << endl;
    }

    // Friend Function
    friend void compareFee(MedicalRecord m1,
                           MedicalRecord m2);
};

// Friend Function Definition
void compareFee(MedicalRecord m1, MedicalRecord m2)
{
    cout << "\n===== Fee Comparison =====" << endl;

    if (m1.consultationFee > m2.consultationFee)
    {
        cout << m1.doctorName
             << " has higher consultation fee." << endl;
    }
    else if (m2.consultationFee > m1.consultationFee)
    {
        cout << m2.doctorName
             << " has higher consultation fee." << endl;
    }
    else
    {
        cout << "Both doctors have equal consultation fee."
             << endl;
    }
}

int main()
{
    // First Medical Record
    MedicalRecord m1(
        101,
        "Dr. Sharma",
        "Cardiologist",
        501,
        "Rahul",
        "Heart Problem",
        1500
    );

    // Second Medical Record
    MedicalRecord m2(
        102,
        "Dr. Mehta",
        "Neurologist",
        502,
        "Amit",
        "Migraine",
        2000
    );

    // Display records
    m1.display();
    m2.display();

    // Compare consultation fees
    compareFee(m1, m2);

    return 0;
}
