-- create index on author name, chapter name, comic name, translation group name, (rating, genre)
create table if not exists User(
    userID integer PRIMARY KEY AUTOINCREMENT,
    username varchar not null,
    email varchar not null unique,
    password varchar not null
);

create table if not exists Donation(
    dateDonate varchar,
    amount double,
    additionalNote varchar default null,
    fk_userID integer not null,
    foreign key (fk_userID) references User(userID) on update cascade on delete cascade
);

create table if not exists UserWithLibrary (
    fk_userID integer,
    fk_libraryID integer,
    primary key (fk_userID, fk_libraryID),
    foreign key (fk_userID) references User(userID) on update cascade on delete cascade,
    foreign key (fk_libraryID) references Library(libraryID) on update cascade on delete cascade
);

create table if not exists Library(
    libraryID integer PRIMARY key AUTOINCREMENT,
    libraryName varchar not null,
    numberOfComics integer default 0,
    share varchar default 'false' check(share in ('true', 'false'))
);

create table if not exists ComicInLibrary(
    fk_libraryID integer,
    fk_comicID integer,
    userStatus varchar check(userStatus in ('Unfollow', 'Reading', 'Completed', 'On-Hold', 'Dropped', 'Plan to read')),
    comicRating double check((comicRating >= 1 and comicRating <= 5) or comicRating is null),
    dateAdded varchar not null,
    primary key (fk_libraryID, fk_comicID),
    foreign key (fk_libraryID) references Library(libraryID) on update cascade on delete cascade,
    foreign key (fk_comicID) references Comic(comicID) on update cascade on delete cascade
);

create table if not exists Comic(
    comicID integer PRIMARY key AUTOINCREMENT,
    comicName varchar,
    comicCountry varchar,
    "format" varchar,
    sypnopsis varchar,
    genre varchar,
    comicStatus varchar default 'Ongoing' check(comicStatus in ('Ongoing', 'Completed')),
    dateCreated varchar,
    dateEnded varchar default null
);

create table if not exists ComicByAuthor(
    fk_authorID integer,
    fk_comicID integer,
    authorGroupName varchar default null,
    primary key (fk_authorID, fk_comicID),
    foreign key (fk_authorID) references Author(authorID) on update cascade on delete cascade,
    foreign key (fk_comicID) references Comic(comicID) on update cascade on delete cascade
);

create table if not exists Author(
    authorID integer primary key AUTOINCREMENT,
    authorName varchar not null,
    authorCountry varchar
);

create table if not exists Chapter(
    chapterID integer primary key AUTOINCREMENT,
    fk_comicID integer,
    fk_translationGroupID integer,
    lang varchar not null,
    chapterName varchar,
    chapterNumber double,
    foreign key (fk_comicID) references Comic(comicID) on update cascade on delete cascade,
    foreign key (fk_translationGroupID) references TranslationGroup(translationGroupID) on update cascade on delete set null -- if group is gone, comic still there
);

create table if not exists TranslationGroup(
    translationGroupID integer primary key,
    groupName varchar not null,
    "description" varchar
);

create table if not exists Page(
    pageID integer primary key AUTOINCREMENT,
    fk_chapterID integer,
    pageNumber integer check(pageNumber > 0),
    pageLink varchar,
    foreign key (fk_chapterID) references Chapter(chapterID) on update cascade on delete cascade
);

create index if not exists idxPage on Page(fk_chapterID);

create trigger updateLib after insert on UserWithLibrary
for each row
begin
    update Library set share = 'true' where Library.libraryID = new.fk_libraryID and (select count(*) from UserWithLibrary where fk_libraryID = new.fk_libraryID) > 1;
end;

create trigger updateComicCount after insert on ComicInLibrary
for each row
begin
    update Library set numberOfComics = numberOfComics + 1 where Library.libraryID = new.fk_libraryID;
end;