---
name: asq-web-search
description: Use "asq" command to do AI-based Web Search
---

Basic use: Pass question and get the answer.

```
$ asq "how tall is Mount Fuji"
Mount Fuji is 3,776 meters (12,389 feet)...

Search queries: Mount Fuji height meters
  https://en.wikipedia.org/wiki/Mount_Fuji
  https://www.britannica.com/place/Mount-Fuji
```

Use different "engine"s. Try diffent engine if the first engine doens't give you suffient answer.

```
asq "when is the next total solar eclipse"

asq -e claude "rust async trait Send bound workaround"

asq -e gpt "What's new in PostgreSQL 18"
```
