CREATE SCHEMA if not exists todoapp;

CREATE table if not exists todoapp.users(
    id              SERIAL          PRIMARY KEY,
    version         bigint          not null default 1,
    full_name       varchar(100)    not null CHECK(char_length(full_name) BETWEEN 3 and 100),
    phone_number    varchar(15)              CHECK(
        phone_number ~ '^\+[0-9]+$'
        and char_length(phone_number) BETWEEN 10 and 15
    )

);

CREATE table if not exists todoapp.tasks(
    id              SERIAL          PRIMARY KEY,
    version         bigint          not null default 1,
    title           varchar(100)    not null CHECK(char_length(title) between 1 and 100),
    description     varchar(1000)            CHECK(char_length(description) between 1 and 1000),
    completed       boolean         not null,
    created_at      timestamptz     not null,
    completed_at    timestamptz,

    CHECK(
        (completed=FALSE and completed_at is null)
        or
        (completed=TRUE and completed_at is not null and completed_at >= created_at)
    ),

    author_user_id  integer         not null references todoapp.users(id)
);