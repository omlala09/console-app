namespace WebApiProject.Models;

// Custom exception type, caught specifically by ExceptionMiddleware
// to demonstrate structured Exception Handling.
public class NotFoundException : Exception
{
    public NotFoundException(string message) : base(message) { }
}
