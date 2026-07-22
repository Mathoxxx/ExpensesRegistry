class AppSchema {
  static const String accountsTable = 'accounts';
  static const String categoriesTable = 'categories';
  static const String expensesTable = 'expenses';
  static const String incomeTable = 'income';
  static const String budgetsTable = 'budgets';
  static const String tagsTable = 'tags';
  static const String transactionTagsTable = 'transaction_tags';

  static const List<String> createTables = [
    '''
    CREATE TABLE $accountsTable (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      type TEXT NOT NULL,
      balance REAL NOT NULL DEFAULT 0.0,
      createdAt INTEGER NOT NULL
    )
    ''',
    '''
    CREATE TABLE $categoriesTable (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      color INTEGER NOT NULL,
      icon TEXT NOT NULL,
      createdAt INTEGER NOT NULL
    )
    ''',
    '''
    CREATE TABLE $expensesTable (
      id TEXT PRIMARY KEY,
      amount REAL NOT NULL,
      date INTEGER NOT NULL,
      description TEXT,
      categoryId TEXT NOT NULL,
      accountId TEXT NOT NULL,
      createdAt INTEGER NOT NULL,
      FOREIGN KEY (categoryId) REFERENCES $categoriesTable (id) ON DELETE RESTRICT,
      FOREIGN KEY (accountId) REFERENCES $accountsTable (id) ON DELETE CASCADE
    )
    ''',
    '''
    CREATE TABLE $incomeTable (
      id TEXT PRIMARY KEY,
      amount REAL NOT NULL,
      date INTEGER NOT NULL,
      description TEXT,
      accountId TEXT NOT NULL,
      createdAt INTEGER NOT NULL,
      FOREIGN KEY (accountId) REFERENCES $accountsTable (id) ON DELETE CASCADE
    )
    ''',
    '''
    CREATE TABLE $budgetsTable (
      id TEXT PRIMARY KEY,
      month INTEGER NOT NULL,
      year INTEGER NOT NULL,
      categoryId TEXT NOT NULL,
      amountLimit REAL NOT NULL,
      createdAt INTEGER NOT NULL,
      FOREIGN KEY (categoryId) REFERENCES $categoriesTable (id) ON DELETE CASCADE
    )
    ''',
    '''
    CREATE TABLE $tagsTable (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      createdAt INTEGER NOT NULL
    )
    ''',
    '''
    CREATE TABLE $transactionTagsTable (
      transactionId TEXT NOT NULL,
      tagId TEXT NOT NULL,
      transactionType TEXT NOT NULL, -- 'EXPENSE' or 'INCOME'
      PRIMARY KEY (transactionId, tagId),
      FOREIGN KEY (tagId) REFERENCES $tagsTable (id) ON DELETE CASCADE
    )
    '''
  ];
}
