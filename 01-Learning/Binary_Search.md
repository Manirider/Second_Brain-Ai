tags: [dsa, algorithms, searching]
created: 2026-05-15
status: active
difficulty: intermediate
domain: algorithms
related:
  - Semantic_Search
  - System_Design_Fundamentals
# 🔎 Binary Search: The Algorithm of Precision

## 📖 Definition
Binary Search is a search algorithm that finds a target value in a **sorted collection** by repeatedly halving the search space. Time Complexity: **O(log n)**.

## 🧠 Real-World Analogy
Binary search is like finding a word in a physical dictionary. You open the middle — if your word comes before, you close the right half. If after, you close the left half. You never re-read what you've eliminated.

## 💻 Template: The Reliable Implementation
```python
def binary_search(nums: list[int], target: int) -> int:
    lo, hi = 0, len(nums) - 1

    while lo <= hi:
        mid = lo + (hi - lo) // 2
        
        if nums[mid] == target:
            return mid
        elif nums[mid] < target:
            lo = mid + 1
        else:
            hi = mid - 1
    
    return -1

```
> [!IMPORTANT]
> Use `lo + (hi - lo) // 2` NOT `(lo + hi) // 2`. The latter overflows in C++ with large integers (a famous Java bug that existed for 9 years).

## 🏋️ Advanced Patterns

### Finding the Leftmost Insertion Point
```python
import bisect
bisect.bisect_left(nums, target)

```

### Binary Search on Answer Space
Many problems aren't about finding a value in an array. They're about finding the **minimum valid answer** over a monotonic function:
```python
lo, hi = min_possible, max_possible
while lo < hi:
    mid = lo + (hi - lo) // 2
    if condition(mid):
        hi = mid
    else:
        lo = mid + 1

```

## ⚠️ Common Mistakes
- **Off-by-one errors**: The classic `lo < hi` vs `lo <= hi` confusion. Know which invariant you're maintaining.
- **Unsorted input**: Binary Search is only correct on sorted data. Always verify.
- **Infinite loops**: If `lo = mid` without narrowing the window, you loop forever.

## 🎤 Interview Angle
Binary search isn't just an algorithm — it's a **thinking pattern**. When you see a problem with a "minimum/maximum satisfying condition" shape on a monotonic function, think binary search. Common examples: `Koko Eating Bananas`, `Capacity To Ship Packages`, `Find Peak Element`.

## 🔗 Related Notes
- [[Semantic_Search|Binary Search in HNSW Graph Layers]]
- [[System_Design_Fundamentals|Estimation & Order of Magnitude Thinking]]

