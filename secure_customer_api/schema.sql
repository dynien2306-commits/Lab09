create table customers
(
    id            bigint auto_increment
        primary key,
    customer_code varchar(20)                         not null,
    full_name     varchar(100)                        not null,
    email         varchar(100)                        not null,
    phone         varchar(20)                         null,
    address       text                                null,
    status        enum ('ACTIVE', 'INACTIVE')         not null,
    created_at    timestamp default CURRENT_TIMESTAMP null,
    updated_at    timestamp default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    constraint customer_code
        unique (customer_code),
    constraint email
        unique (email)
);

create table users
(
    id                 bigint auto_increment
        primary key,
    username           varchar(50)                          not null,
    email              varchar(100)                         not null,
    password           varchar(255)                         not null,
    full_name          varchar(100)                         not null,
    role               enum ('ADMIN', 'USER')               not null,
    is_active          tinyint(1) default 1                 null,
    created_at         timestamp  default CURRENT_TIMESTAMP null,
    updated_at         timestamp  default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    reset_token        varchar(100)                         null,
    reset_token_expiry datetime(6)                          null,
    constraint email
        unique (email),
    constraint username
        unique (username)
);

create table refresh_tokens
(
    id          bigint auto_increment
        primary key,
    expiry_date datetime(6)  not null,
    token       varchar(255) not null,
    user_id     bigint       null,
    constraint UKghpmfn23vmxfu3spu3lfg4r2d
        unique (token),
    constraint FK1lih5y2npsf8u5o3vhdb9y0os
        foreign key (user_id) references users (id)
);
