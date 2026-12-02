import java.util.Scanner;

class Employee {
    protected String employeeName;

    Employee(String employeeName) {
        this.employeeName = employeeName;
    }

    double calculateBonus() {
        return 0;
    }

    double calculateBonus(double amount) {
        return 0;
    }
}

class TechnicalEmployee extends Employee {
    private double basicSalary;
    private int rating;

    TechnicalEmployee(String name, double salary, int rating) {
        super(name);
        basicSalary = salary;
        this.rating = rating;
    }

    double calculateBonus() {
        return calculateBonus(basicSalary, rating);
    }

    double calculateBonus(double salary, int employeeRating) {
        return salary * employeeRating * 2 / 100;
    }
}

class SalesEmployee extends Employee {
    private double salesAmount;

    SalesEmployee(String name, double amount) {
        super(name);
        salesAmount = amount;
    }

    double calculateBonus() {
        return calculateBonus(salesAmount);
    }

    double calculateBonus(double amount) {
        return amount * 3 / 100;
    }
}

public class EmployeePerformanceBonus {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int type = sc.nextInt();
        String name = sc.next();
        Employee employee;
        double earnings;

        if (type == 1) {
            double salary = sc.nextDouble();
            int rating = sc.nextInt();
            employee = new TechnicalEmployee(name, salary, rating);
            earnings = salary;
        } else {
            earnings = sc.nextDouble();
            employee = new SalesEmployee(name, earnings);
        }

        double bonus = employee.calculateBonus();
        System.out.println("Employee Name: " + name);
        System.out.printf("Bonus: %.2f%n", bonus);
        System.out.printf("Total Earnings: %.2f%n", earnings + bonus);
        sc.close();
    }
}