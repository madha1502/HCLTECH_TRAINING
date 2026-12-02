import java.util.Scanner;

abstract class Employee {
    private int employeeId;
    private String employeeName;

    Employee(int employeeId, String employeeName) {
        this.employeeId = employeeId;
        this.employeeName = employeeName;
    }

    public int getEmployeeId() {
        return employeeId;
    }

    public String getEmployeeName() {
        return employeeName;
    }

    abstract double calculateSalary();
}

class FullTimeEmployee extends Employee {
    private double monthlySalary;

    FullTimeEmployee(int id, String name, double salary) {
        super(id, name);
        monthlySalary = salary;
    }

    double calculateSalary() {
        return monthlySalary;
    }
}

class ContractEmployee extends Employee {
    private int workingDays;
    private double dailyRate;

    ContractEmployee(int id, String name, int days, double rate) {
        super(id, name);
        workingDays = days;
        dailyRate = rate;
    }

    double calculateSalary() {
        return workingDays * dailyRate;
    }
}

public class EmployeeSalaryProcessing {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int type = sc.nextInt();
        int id = sc.nextInt();
        String name = sc.next();
        Employee employee;

        if (type == 1) {
            employee = new FullTimeEmployee(id, name, sc.nextDouble());
        } else {
            employee = new ContractEmployee(id, name, sc.nextInt(), sc.nextDouble());
        }

        System.out.println("Employee ID: " + employee.getEmployeeId());
        System.out.println("Employee Name: " + employee.getEmployeeName());
        System.out.printf("Salary: %.2f%n", employee.calculateSalary());
        sc.close();
    }
}