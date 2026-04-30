// Quiz.java (in src/quiz package)
package quiz;

import java.util.ArrayList;
import java.util.List;

public class Quiz {
    private List<Question> questions;

    public Quiz() {
        questions = new ArrayList<>();
        initializeQuestions();
    }

    private void initializeQuestions() {
        // 20 Core Java MCQs
        questions.add(new Question("What is the size of float variable in Java?", "8 bit", "16 bit", "32 bit", "64 bit", "C", "Float is 32 bit single precision."));
        questions.add(new Question("Which of these is not a primitive data type in Java?", "int", "boolean", "String", "double", "C", "String is a class, not primitive."));
        questions.add(new Question("What is the default value of byte variable?", "0", "0.0", "null", "undefined", "A", "Byte default is 0."));
        questions.add(new Question("Which keyword is used to inherit a class?", "super", "this", "extends", "implements", "C", "extends for class inheritance."));
        questions.add(new Question("What does JVM stand for?", "Java Virtual Machine", "Java Visual Machine", "Java Variable Machine", "None", "A", "JVM interprets bytecode."));
        questions.add(new Question("Which method is the entry point for Java programs?", "run()", "main()", "start()", "init()", "B", "public static void main(String[] args)"));
        questions.add(new Question("What is the return type of Constructors?", "int", "void", "No return type", "boolean", "C", "Constructors have no return type."));
        questions.add(new Question("Which of these is a wrapper class?", "int", "Integer", "primitive", "None", "B", "Integer wraps int."));
        questions.add(new Question("What is used to handle exceptions in Java?", "try-catch", "if-else", "switch", "for", "A", "try-catch for exception handling."));
        questions.add(new Question("Which collection class allows duplicates?", "Set", "List", "Map", "Queue", "B", "List allows duplicates."));
        questions.add(new Question("What is the parent class of all classes in Java?", "Object", "Class", "Super", "None", "A", "Object is the root class."));
        questions.add(new Question("Which keyword makes a variable unchangeable?", "static", "final", "abstract", "volatile", "B", "final for constants."));
        questions.add(new Question("What is polymorphism?", "One form many behaviors", "Many forms one behavior", "Inheritance", "Encapsulation", "A", "Method overriding/overloading."));
        questions.add(new Question("Which access modifier is default?", "public", "private", "protected", "package-private", "D", "No modifier means package-private."));
        questions.add(new Question("What does '==' compare for objects?", "Values", "References", "Types", "None", "B", "Compares memory addresses."));
        questions.add(new Question("Which interface has no methods?", "Serializable", "Comparable", "Runnable", "Iterable", "A", "Marker interface."));
        questions.add(new Question("What is garbage collection?", "Manual memory management", "Automatic memory management", "Variable declaration", "None", "B", "JVM handles it."));
        questions.add(new Question("Which loop is guaranteed to execute at least once?", "for", "while", "do-while", "foreach", "C", "do-while checks condition after."));
        questions.add(new Question("What is synchronization used for?", "Multithreading safety", "Exception handling", "Inheritance", "Polymorphism", "A", "Prevents thread interference."));
        questions.add(new Question("Which is not a valid identifier?", "myVar", "_var", "1var", "$var", "C", "Cannot start with number."));
    }

    public List<Question> getQuestions() {
        return questions;
    }
}