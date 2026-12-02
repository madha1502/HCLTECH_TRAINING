import java.util.Scanner;

class BankAccount {
    protected int accountNumber;
    protected double balance;

    BankAccount(int accountNumber, double balance) {
        this.accountNumber = accountNumber;
        this.balance = balance;
    }

    double calculateFinalBalance() {
        return balance;
    }
}

class SavingsAccount extends BankAccount {
    private double interestRate;

    SavingsAccount(int number, double balance, double rate) {
        super(number, balance);
        interestRate = rate;
    }

    double calculateFinalBalance() {
        return balance + balance * interestRate / 100;
    }
}

class CurrentAccount extends BankAccount {
    private double overdraftLimit;

    CurrentAccount(int number, double balance, double limit) {
        super(number, balance);
        overdraftLimit = limit;
    }

    double calculateFinalBalance() {
        return balance + overdraftLimit;
    }
}

public class BankingAccountManagement {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int type = sc.nextInt();
        int number = sc.nextInt();
        double balance = sc.nextDouble();
        BankAccount account;

        if (type == 1) {
            account = new SavingsAccount(number, balance, sc.nextDouble());
        } else {
            account = new CurrentAccount(number, balance, sc.nextDouble());
        }

        System.out.printf("%.2f%n", account.calculateFinalBalance());
        sc.close();
    }
}