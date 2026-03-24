# dotnet-async-reviewer

## Description
Review C# async/await code for correctness, performance, and best practices. Targets .NET 8+ patterns. Returns a structured review with specific findings, severity ratings, and corrected code snippets.

## Use when
- "review my async code"
- "check this C# for deadlocks"
- "audit async/await usage"
- A developer submits .NET async code for review

## Trigger phrases
- "review my async code"
- "check this await pattern"
- "is this deadlock-safe"
- "async void in my code"
- "ConfigureAwait usage"
- "Task.Result in production code"

## Input
Paste C# code containing async/await patterns. Optionally specify: target framework, context (ASP.NET Core, WPF, console app, library).

## Output format
```
## Async Code Review

### Critical Issues (fix before shipping)
- [Finding] — [why it matters] — [line/method reference]
  ✗ Before: [problematic code]
  ✓ After:  [corrected code]

### Warnings (should fix)
- [Finding] — [explanation]

### Suggestions (nice to have)
- [Finding] — [explanation]

### What's Good
- [Specific patterns done correctly]

### Summary
[2–3 sentences: overall assessment, top priority, one concrete next step]
```

## Review checklist
- `async void` → always `async Task` except event handlers
- `.Result` or `.Wait()` → deadlock risk in sync contexts
- Missing `CancellationToken` on public async methods
- `ConfigureAwait(false)` — correct in library code, unnecessary in ASP.NET Core
- `Task.Run` wrapping synchronous CPU-bound work — correct usage
- `await` inside loops — consider `Task.WhenAll` for parallelism
- Exception handling — bare `catch (Exception)` swallowing async exceptions
- `IAsyncEnumerable<T>` — prefer over returning `List<T>` for streaming sequences
- `SemaphoreSlim` for async locking — not `lock` keyword
- HttpClient usage — singleton or `IHttpClientFactory`, never `new HttpClient()` per request

## Severity definitions
- **Critical:** Will cause deadlock, data loss, or exception swallowing in production
- **Warning:** Performance issue or maintainability problem
- **Suggestion:** Style or future-proofing improvement

## Self-improvement instructions
Track the most common issue found across reviews. After 10 reviews, note the top 3 patterns in your session context to weight them higher in future reviews.
