create table if not exists apiInventoryOrgEnvironments
(
    id             int auto_increment
        primary key,
    apiInventoryId int not null,
    apiOrgEnvId    int not null
)
    engine = InnoDB
    charset = utf8mb3;

create table if not exists apiorigins
(
    id      int auto_increment
        primary key,
    name    varchar(50)      not null,
    enabled bit default b'1' not null
)
    engine = InnoDB
    charset = utf8mb4;

create table if not exists apiplatforms
(
    id   int auto_increment
        primary key,
    name varchar(255) not null
)
    engine = InnoDB;

create table if not exists assessmenthistory
(
    id              int auto_increment
        primary key,
    assessmentId    int                                not null,
    logtime         datetime default CURRENT_TIMESTAMP not null,
    apiId           int                                not null,
    evalDate        date                               null,
    stateId         int                                not null,
    submittedDate   date                               null,
    assessorId      int                                null,
    iteration       int                                null,
    buildID         varchar(255) charset utf8mb4       null,
    certificationID varchar(45) charset utf8mb4        null,
    dateInformed    date                               null,
    intakeId        int                                not null,
    notes           varchar(4096) charset utf8mb4      null,
    importGuid      varchar(36) charset utf8mb4        null,
    supersededById  int                                null,
    dateAdded       datetime default CURRENT_TIMESTAMP not null,
    dateModified    datetime                           null,
    lastModifiedBy  varchar(45) charset utf8mb4        null,
    orgEnvId        int                                null,
    jiraId          varchar(255)                       null
)
    engine = InnoDB
    charset = utf8mb3;

create index assessmenthistory_assessments_FK
    on assessmenthistory (assessmentId);

create table if not exists assessmentresulthistory
(
    id                    bigint auto_increment
        primary key,
    assessmentresultId    bigint                             not null,
    logtime               datetime default CURRENT_TIMESTAMP not null,
    assessmentId          int                                not null,
    standardId            int                                null,
    present               bit      default b'0'              not null,
    notes                 varchar(4096) charset latin1       null,
    isCompensated         bit      default b'0'              not null,
    compensatedSLAId      int                                null,
    completedDate         date                               null,
    finalSLAId            int                                null,
    dateInformed          date                               null,
    compensatingcontrolId int                                null,
    dateAdded             datetime default CURRENT_TIMESTAMP not null,
    dateModified          datetime                           null,
    lastModifiedBy        varchar(45) charset latin1         null,
    initialSLAId          int                                null
)
    engine = InnoDB
    charset = utf8mb3;

create index assessmentresulthistory_assessmentresults_FK
    on assessmentresulthistory (assessmentresultId);

create table if not exists automationStrategy
(
    id       int auto_increment
        primary key,
    strategy mediumtext null
)
    engine = InnoDB;

create table if not exists communcations
(
    id             int auto_increment
        primary key,
    type           varchar(45)   null,
    emailTo        varchar(512)  null,
    emailFrom      varchar(255)  null,
    emailCC        varchar(255)  null,
    emailSubject   varchar(255)  null,
    emailBody      varchar(4096) null,
    emailSignature varchar(255)  null
)
    engine = InnoDB;

create table if not exists considerationareas
(
    id   int auto_increment
        primary key,
    name varchar(200) not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists consumertypes
(
    id        int auto_increment
        primary key,
    name      varchar(200) not null,
    riskScore int          not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists consumptionbreadths
(
    id        int auto_increment
        primary key,
    name      varchar(200) not null,
    riskScore int          not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists contactroles
(
    id   int auto_increment
        primary key,
    role varchar(100) not null,
    constraint uc_role
        unique (role)
)
    engine = InnoDB;

create table if not exists contacts
(
    id            int auto_increment
        primary key,
    firstname     varchar(200)     null,
    lastname      varchar(200)     null,
    email         varchar(250)     null,
    roleId        int              not null,
    name          varchar(200)     not null,
    vpId_director int              null,
    ntId          varchar(45)      null,
    active        bit default b'0' not null,
    constraint ix_name_uq
        unique (name, roleId),
    constraint uc_contactname
        unique (firstname, lastname),
    constraint fk_role
        foreign key (roleId) references contactroles (id)
)
    engine = InnoDB;

create table if not exists apis
(
    id               int auto_increment
        primary key,
    apiOriginId      int                                not null,
    apiProxyPath     varchar(255)                       not null,
    apiBasePath      varchar(255)                       not null,
    apiResourcePath  varchar(255)                       not null,
    clearwaterURL    longtext                           not null,
    proxyURL         longtext                           not null,
    microserviceURL  varchar(1024)                      not null,
    artifactoryURL   varchar(1024)                      not null,
    purposeOfAPI     varchar(4096)                      not null,
    srVpOwnerId      int                                null,
    vpOwnerId        int                                not null,
    directorOwnerId  int                                not null,
    srManagerOwnerId int                                null,
    managerOwnerId   int                                null,
    pointOfContactId int                                not null,
    knownConsumers   varchar(4096)                      not null,
    apiInventoryId   int                                not null,
    apiPlatformId    int      default 1                 not null,
    dateAdded        datetime default CURRENT_TIMESTAMP not null,
    dateModified     datetime                           null,
    lastModifiedBy   varchar(45)                        null,
    constraint ix_uq_apis_proxybaseresource
        unique (apiProxyPath, apiBasePath, apiResourcePath),
    constraint fk_apis_apiPlatformId_apiplatforms_id
        foreign key (apiPlatformId) references apiplatforms (id),
    constraint fk_apis_apiorigins_apiorigin_id
        foreign key (apiOriginId) references apiorigins (id),
    constraint fk_apis_contacts_directorownerid
        foreign key (directorOwnerId) references contacts (id),
    constraint fk_apis_contacts_vpownerid
        foreign key (vpOwnerId) references contacts (id)
)
    engine = InnoDB
    charset = utf8mb4;

create table if not exists apihistory
(
    id               int auto_increment
        primary key,
    apiId            int                                not null,
    logtime          datetime default CURRENT_TIMESTAMP not null,
    apiOriginId      int                                not null,
    apiProxyPath     varchar(255) charset utf8mb4       not null,
    apiBasePath      varchar(255) charset utf8mb4       not null,
    apiResourcePath  varchar(255) charset utf8mb4       not null,
    clearwaterURL    longtext charset utf8mb4           not null,
    proxyURL         longtext charset utf8mb4           not null,
    microserviceURL  varchar(1024) charset utf8mb4      not null,
    artifactoryURL   varchar(1024) charset utf8mb4      not null,
    purposeOfAPI     varchar(4096) charset utf8mb4      not null,
    srVpOwnerId      int                                null,
    vpOwnerId        int                                not null,
    directorOwnerId  int                                not null,
    pointOfContactId int                                not null,
    managerOwnerId   int                                null,
    srManagerOwnerId int                                null,
    knownConsumers   varchar(4096) charset utf8mb4      not null,
    apiInventoryId   int                                null,
    apiPlatformId    int      default 1                 not null,
    dateAdded        datetime default CURRENT_TIMESTAMP not null,
    dateModified     datetime                           null,
    lastModifiedBy   varchar(45) charset utf8mb4        null,
    constraint apihistory_apis_FK
        foreign key (apiId) references apis (id)
            on delete cascade
)
    engine = InnoDB
    charset = utf8mb3;

create index fk_apis_apiPlatformId_apiplatforms_id_idx
    on apis (apiPlatformId);

create index fk_apis_contacts_directorownerid_idx
    on apis (directorOwnerId);

create index fk_apis_contacts_vpownerid_idx
    on apis (vpOwnerId);

create index fk_apis_proxybaseresource
    on apis (apiProxyPath, apiBasePath, apiResourcePath);

create trigger apis_AFTER_UPDATE
    after update
    on apis
    for each row
BEGIN

    ########################################
# Moving the old records to history table
########################################

    INSERT INTO `api_assessment`.`apihistory`
    (
        apiId,
        `apiOriginId`,
        `apiProxyPath`,
        `apiBasePath`,
        `apiResourcePath`,
        `clearwaterURL`,
        `proxyURL`,
        `microserviceURL`,
        `artifactoryURL`,
        `purposeOfAPI`,
        `srVpOwnerId`,
        `vpOwnerId`,
        `directorOwnerId`,
        `pointOfContactId`,
        `managerOwnerId`,
        `srManagerOwnerId`,
        `knownConsumers`,
        `apiInventoryId`,
        `apiPlatformId`,
        `dateAdded`,
        `dateModified`,
        `lastModifiedBy`)
    VALUES
        (
            old.id,
            old.`apiOriginId`,
            old.`apiProxyPath`,
            old.`apiBasePath`,
            old.`apiResourcePath`,
            old.`clearwaterURL`,
            old.`proxyURL`,
            old.`microserviceURL`,
            old.`artifactoryURL`,
            old.`purposeOfAPI`,
            old.`srVpOwnerId`,
            old.`vpOwnerId`,
            old.`directorOwnerId`,
            old.`pointOfContactId`,
            old.`managerOwnerId`,
            old.`srManagerOwnerId`,
            old.`knownConsumers`,
            old.`apiInventoryId`,
            old.`apiPlatformId`,
            old.`dateAdded`,
            old.`dateModified`,
            old.`lastModifiedBy`
        );


END;

create index fk_role_idx
    on contacts (roleId);

create table if not exists datasensitivities
(
    id        int auto_increment
        primary key,
    name      varchar(200) not null,
    riskScore int          not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists apiInventory
(
    id                       int auto_increment
        primary key,
    apiOriginID              int          not null,
    apiPlatformID            int          not null,
    apiProxyPath             varchar(255) not null,
    apiBasePath              varchar(512) not null,
    apiResourcePath          varchar(512) not null,
    apiHTTPMethod            varchar(45)  null,
    ClearwaterURL            longtext     null,
    ProxyURL                 longtext     null,
    akmId                    varchar(25)  null,
    akmName                  varchar(255) null,
    apigeeSaasEnvironments   varchar(45)  null,
    apigeeOnPremEnvironments varchar(45)  null,
    loggingMethod            varchar(45)  null,
    authZ_1_2                varchar(45)  null,
    isAssessed               varchar(45)  null,
    srVpOwnerId              int          null,
    vpOwnerId                int          null,
    directorOwnerId          int          null,
    srManagerOwnerId         int          null,
    managerOwnerId           int          null,
    pointOfContactId         int          null,
    apiCreatedDate           date         null,
    inventorySource          varchar(200) null,
    consumerTypeID           int          not null,
    consumptionBreadthId     int          not null,
    dataSensitivityId        int          not null,
    rasScore                 int          not null,
    dateAdded                datetime     null,
    purposeOfAPI             longtext     null,
    syncStatus               varchar(45)  null,
    syncNotes                varchar(255) null,
    syncTime                 datetime     null,
    knownConsumers           longtext     null,
    isDeprecated             varchar(20)  null,
    envsIdentified           varchar(20)  null,
    dateModified             datetime     null,
    lastModifiedBy           varchar(45)  null,
    constraint fk_apiinventory_apiorigins_apioriginid_id
        foreign key (apiOriginID) references apiorigins (id),
    constraint fk_apiinventory_apiplatforms_apiplatform_id
        foreign key (apiPlatformID) references apiplatforms (id),
    constraint fk_apiinventory_consumertypes_consumertypeid_id
        foreign key (consumerTypeID) references consumertypes (id),
    constraint fk_apiinventory_consumptionbreadths_consumptionbreadthid_id
        foreign key (consumptionBreadthId) references consumptionbreadths (id),
    constraint fk_apiinventory_contacts_directorownerid_id
        foreign key (directorOwnerId) references contacts (id),
    constraint fk_apiinventory_contacts_vpownerid_id
        foreign key (vpOwnerId) references contacts (id),
    constraint fk_apiinventory_datasensitivities_datasensitivityid_id
        foreign key (dataSensitivityId) references datasensitivities (id)
)
    engine = InnoDB
    charset = utf8mb3;

create index apiOrigin_idx
    on apiInventory (apiOriginID);

create index apiPlatformID_idx
    on apiInventory (apiPlatformID);

create index consumerTypeId_idx
    on apiInventory (consumerTypeID);

create index consumptionBreadthId_idx
    on apiInventory (consumptionBreadthId);

create index dataSensitvityId_idx
    on apiInventory (dataSensitivityId);

create index fk_inventory_contacts_directorownerid_idx
    on apiInventory (directorOwnerId);

create index fk_inventory_contacts_vpownerid_idx
    on apiInventory (vpOwnerId);

create trigger apiInventory_AFTER_INSERT
    after insert
    on apiInventory
    for each row
BEGIN
    declare apiIdValue INT;
-- declare importGuidStr VARCHAR(36);


    select a.id into apiIdValue from apis a where a.apiProxyPath = new.apiProxyPath  AND a.apiBasePath = new.apiBasePath AND a.apiResourcePath = new.apiResourcePath limit 1;

-- SELECT UUID() AS UUID_Value INTO importGuidStr;

    if apiIdValue is not null and apiIdValue > 0
    then
        INSERT INTO api_assessment.apiInventoryhistory
        (
            apiInventoryId,
            apiOriginID,
            apiPlatformID,
            apiProxyPath,
            apiBasePath,
            apiResourcePath,
            apiHTTPMethod,
            ClearwaterURL,
            ProxyURL,
            akmId,
            akmName,
            apigeeSaasEnvironments,
            apigeeOnPremEnvironments,
            loggingMethod,
            authZ_1_2,
            isAssessed,
            srVpOwnerId,
            vpOwnerId,
            directorOwnerId,
            managerOwnerId,
            srManagerOwnerId,
            pointOfContactId,
            apiCreatedDate,
            inventorySource,
            consumerTypeID,
            consumptionBreadthId,
            dataSensitivityId,
            rasScore,
            dateAdded,
            dateModified,
            lastModifiedBy)
        VALUES
            (
                new.id,
                new.apiOriginID,
                new.apiPlatformID,
                new.apiProxyPath,
                new.apiBasePath,
                new.apiResourcePath,
                new.apiHTTPMethod,
                new.ClearwaterURL,
                new.ProxyURL,
                new.akmId,
                new.akmName,
                new.apigeeSaasEnvironments,
                new.apigeeOnPremEnvironments,
                new.loggingMethod,
                new.authZ_1_2,
                new.isAssessed,
                new.srVpOwnerId,
                new.vpOwnerId,
                new.directorOwnerId,
                new.managerOwnerId,
                new.srManagerOwnerId,
                new.pointOfContactId,
                new.apiCreatedDate,
                new.inventorySource,
                new.consumerTypeID,
                new.consumptionBreadthId,
                new.dataSensitivityId,
                new.rasScore,
                new.dateAdded,
                new.dateModified,
                new.lastModifiedBy
            );
        ########################################
        # Updating the APIs table to keep the data in sync
        ########################################
        UPDATE apis
        SET
            apiOriginID  = new.apiOriginID
          ,    apiPlatformID = new.apiPlatformID
          ,    ClearwaterURL = new.ClearwaterURL
          ,    ProxyURL = new.ProxyURL
          ,    srVpOwnerId = new.srVpOwnerId
          ,    vpOwnerId = new.vpOwnerId
          ,    directorOwnerId = new.directorOwnerId
          ,    managerOwnerId = new.managerOwnerId
          ,    srManagerOwnerId = new.srManagerOwnerId
          ,    pointOfContactId = new.pointOfContactId
          ,     dateModified = CURRENT_TIME()
          ,     lastModifiedBy = new.lastModifiedBy
          ,    apiInventoryId = new.id
        WHERE
            id = apiIdValue;
    else
        INSERT INTO apis (
                               apiInventoryId
                         ,    apiOriginID
                         ,    apiPlatformID
                         ,    apiProxyPath
                         ,    apiBasePath
                         ,    apiResourcePath
                         ,    ClearwaterURL
                         ,    ProxyURL
                         ,    microserviceURL
                         ,    artifactoryURL
                         , 	 purposeOfAPI
                         , 	 knownConsumers
            -- , 	 importGuid
                         ,    srVpOwnerId
                         ,    vpOwnerId
                         ,    directorOwnerId
                         ,    managerOwnerId
                         ,    srManagerOwnerId
                         ,    pointOfContactId
                         ,     dateAdded
                         ,     lastModifiedBy
        )
        VALUES
            (
                  new.Id
            ,    new.apiOriginID
            ,    new.apiPlatformID
            ,    new.apiProxyPath
            ,    new.apiBasePath
            ,    new.apiResourcePath
            ,    new.ClearwaterURL
            ,    new.ProxyURL
            ,    'Not set'
            ,    'Not set'
            ,    'Not set'
            ,    'Not set'
                -- ,    importGuidStr
            ,    new.srVpOwnerId
            ,    new.vpOwnerId
            ,    new.directorOwnerId
            ,    new.managerOwnerId
            ,    new.srManagerOwnerId
            ,    new.pointOfContactId
            ,     CURRENT_TIME()
            ,     new.lastModifiedBy
            );
        -- a.apiProxyPath = new.apiProxyPath
        -- AND a.apiBasePath = new.apiBasePath
        -- AND a.apiResourcePath = new.apiResourcePath ;
        INSERT INTO api_assessment.assessments (apiId, stateId, submittedDate, intakeId, dateAdded)
        VALUES (
                   (SELECT id
                    FROM api_assessment.apis
                    WHERE apiInventoryId = new.id
                   ),
                   4,
                   CURDATE(),
                   2,
                   NOW()
               );
    end if;

END;

create trigger apiInventory_AFTER_UPDATE
    after update
    on apiInventory
    for each row
BEGIN

    ########################################
# Moving the old records to history table
########################################

    INSERT INTO api_assessment.apiInventoryhistory
    (
        apiInventoryId,
        apiOriginID,
        apiPlatformID,
        apiProxyPath,
        apiBasePath,
        apiResourcePath,
        apiHTTPMethod,
        ClearwaterURL,
        ProxyURL,
        akmId,
        akmName,
        apigeeSaasEnvironments,
        apigeeOnPremEnvironments,
        loggingMethod,
        authZ_1_2,
        isAssessed,
        srVpOwnerId,
        vpOwnerId,
        directorOwnerId,
        managerOwnerId,
        srManagerOwnerId,
        pointOfContactId,
        apiCreatedDate,
        inventorySource,
        consumerTypeID,
        consumptionBreadthId,
        dataSensitivityId,
        rasScore,
        dateAdded,
        dateModified,
        lastModifiedBy)
    VALUES
        (
            old.id,
            old.apiOriginID,
            old.apiPlatformID,
            old.apiProxyPath,
            old.apiBasePath,
            old.apiResourcePath,
            old.apiHTTPMethod,
            old.ClearwaterURL,
            old.ProxyURL,
            old.akmId,
            old.akmName,
            old.apigeeSaasEnvironments,
            old.apigeeOnPremEnvironments,
            old.loggingMethod,
            old.authZ_1_2,
            old.isAssessed,
            old.srVpOwnerId,
            old.vpOwnerId,
            old.directorOwnerId,
            old.managerOwnerId,
            old.srManagerOwnerId,
            old.pointOfContactId,
            old.apiCreatedDate,
            old.inventorySource,
            old.consumerTypeID,
            old.consumptionBreadthId,
            old.dataSensitivityId,
            old.rasScore,
            old.dateAdded,
            old.dateModified,
            old.lastModifiedBy
        );
    ########################################
# Updating the APIs table to keep the data in sync
########################################
    UPDATE apis
    SET
        apiOriginID  = new.apiOriginID
      ,	apiPlatformID = new.apiPlatformID
-- ,	apiProxyPath  = new.apiProxyPath
-- ,	apiBasePath = new.apiBasePath
-- ,	apiResourcePath = new.apiResourcePath
      ,	ClearwaterURL = new.ClearwaterURL
      ,	ProxyURL = new.ProxyURL
      ,	srVpOwnerId = new.srVpOwnerId
      ,	vpOwnerId = new.vpOwnerId
      ,	directorOwnerId = new.directorOwnerId
      ,	managerOwnerId = new.managerOwnerId
      ,	srManagerOwnerId = new.srManagerOwnerId
      ,	pointOfContactId = new.pointOfContactId
      , 	dateModified = CURRENT_TIME()
      , 	lastModifiedBy = new.lastModifiedBy
    WHERE
        apiInventoryId = new.id
    -- apiProxyPath = new.apiProxyPath
-- AND	apiBasePath  = new.apiBasePath
-- AND	apiResourcePath = new.apiResourcePath
    ;


END;

create table if not exists apiInventoryhistory
(
    id                       int auto_increment
        primary key,
    apiInventoryId           int                                not null,
    logtime                  datetime default CURRENT_TIMESTAMP not null,
    apiOriginID              int                                not null,
    apiPlatformID            int                                null,
    apiProxyPath             varchar(255) charset latin1        not null,
    apiBasePath              varchar(512)                       not null,
    apiResourcePath          varchar(512) charset utf8mb4       not null,
    apiHTTPMethod            varchar(45) charset latin1         null,
    ClearwaterURL            longtext charset latin1            null,
    ProxyURL                 longtext                           null,
    akmId                    varchar(25)                        null,
    akmName                  varchar(255) charset latin1        null,
    apigeeSaasEnvironments   varchar(45) charset latin1         null,
    apigeeOnPremEnvironments varchar(45) charset latin1         null,
    loggingMethod            varchar(45) charset latin1         null,
    authZ_1_2                varchar(45) charset latin1         null,
    isAssessed               varchar(45) charset latin1         null,
    srVpOwnerId              int                                null,
    vpOwnerId                int                                null,
    directorOwnerId          int                                null,
    managerOwnerId           int                                null,
    srManagerOwnerId         int                                null,
    pointOfContactId         int                                null,
    apiCreatedDate           date                               null,
    inventorySource          varchar(200) charset latin1        null,
    consumerTypeID           int                                not null,
    consumptionBreadthId     int                                not null,
    dataSensitivityId        int                                not null,
    rasScore                 int                                not null,
    dateAdded                datetime                           null,
    dateModified             datetime                           null,
    lastModifiedBy           varchar(45) charset latin1         null,
    constraint fk_apiInventoryhistory_apiInventoryId_apiInventory_id
        foreign key (apiInventoryId) references apiInventory (id),
    constraint fk_apiInventoryhistory_apiorigins_apiorigin_id
        foreign key (apiOriginID) references apiorigins (id),
    constraint fk_apiInventoryhistory_consumerTypeId_consumerType_id
        foreign key (consumerTypeID) references consumertypes (id),
    constraint fk_apiInventoryhistory_consumptionBreadthId_id
        foreign key (consumptionBreadthId) references consumptionbreadths (id),
    constraint fk_apiInventoryhistory_dataSensitvityId_dataSensitvity_id
        foreign key (dataSensitivityId) references datasensitivities (id),
    constraint fk_apiInventoryhistory_platformid_apiplatform_id
        foreign key (apiPlatformID) references apiplatforms (id)
)
    engine = InnoDB
    charset = utf8mb3;

create index ix_apiInventoryhistory_apiInventory
    on apiInventoryhistory (apiInventoryId);

create index ix_apiInventoryhistory_apiOrigi
    on apiInventoryhistory (apiOriginID);

create index ix_apiInventoryhistory_consumerTypeId
    on apiInventoryhistory (consumerTypeID);

create index ix_apiInventoryhistory_consumptionBreadthId
    on apiInventoryhistory (consumptionBreadthId);

create index ix_apiInventoryhistory_dataSensitvityId
    on apiInventoryhistory (dataSensitivityId);

create index ix_apiInventoryhistory_logtime
    on apiInventoryhistory (logtime);

create index ix_apiInventoryhistory_platformid
    on apiInventoryhistory (apiPlatformID);

create table if not exists environment
(
    id      int auto_increment
        primary key,
    envName varchar(25) not null,
    constraint envName_UNIQUE
        unique (envName)
)
    engine = InnoDB
    charset = utf8mb3;

create table if not exists eoytargets
(
    id           int auto_increment
        primary key,
    annualTarget int  null,
    Year         year null
)
    engine = InnoDB;

create table if not exists experienceProducts
(
    id   int auto_increment
        primary key,
    name varchar(255) not null
)
    engine = InnoDB;

create table if not exists governanceareas
(
    id   int auto_increment
        primary key,
    name varchar(200) not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists governancesubareas
(
    id   int auto_increment
        primary key,
    name varchar(200) not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists intakes
(
    id   int auto_increment
        primary key,
    name varchar(25) not null,
    constraint ix_intakes_name
        unique (name, id)
)
    engine = InnoDB
    charset = utf8mb4;

create table if not exists modernizedRequirement
(
    id                       int          not null
        primary key,
    requirement              mediumtext   null,
    criticality              mediumtext   null,
    devCenterURL             mediumtext   null,
    gitlabURL                mediumtext   null,
    longDescription          longtext     null,
    originalSecurityPractice varchar(250) not null,
    shortDescription         mediumtext   null,
    securityPractice         varchar(250) null,
    constraint originalSecurityPractice_UNIQUE
        unique (originalSecurityPractice)
)
    engine = InnoDB;

create table if not exists organizations
(
    id      int auto_increment
        primary key,
    orgName varchar(20) not null,
    constraint orgName_UNIQUE
        unique (orgName)
)
    engine = InnoDB
    charset = utf8mb3;

create table if not exists apiOrgEnvironments
(
    id           int auto_increment
        primary key,
    platform     int not null,
    organization int not null,
    environment  int not null,
    constraint fk_apiOrgEnv_apiPlatformId_apiplatforms_id
        foreign key (platform) references apiplatforms (id),
    constraint fk_apiOrgEnv_environmentId_environment_id
        foreign key (environment) references environment (id),
    constraint fk_apiOrgEnv_organizationId_organizations_id
        foreign key (organization) references organizations (id)
)
    engine = InnoDB
    charset = utf8mb3;

create index fk_apiOrgEnv_environmentId_environment_id_idx
    on apiOrgEnvironments (environment);

create index fk_apiOrgEnv_organizationId_organizations_id_idx
    on apiOrgEnvironments (organization);

create index fk_apis_apiorigins_apiorigin_id_idx
    on apiOrgEnvironments (platform);

create table if not exists rasbands
(
    id         int auto_increment
        primary key,
    name       varchar(200) not null,
    lowerBound int          not null,
    upperBound int          not null,
    constraint uc_name
        unique (name)
)
    engine = InnoDB;

create table if not exists remediationStatus
(
    id      int auto_increment
        primary key,
    status  varchar(255) null,
    details varchar(255) null,
    constraint id_UNIQUE
        unique (id)
)
    engine = InnoDB
    charset = utf8mb3;

create table if not exists remediationvalues
(
    id               int auto_increment
        primary key,
    remediationValue varchar(25)      null,
    daysToRemediate  int              null,
    isAdvisory       bit default b'0' null,
    constraint uc_name
        unique (remediationValue)
)
    engine = InnoDB;

create table if not exists riskmappings
(
    id                 int auto_increment
        primary key,
    remediationValueId int              not null,
    criticality        int default 1    not null,
    rasBandId          int              not null,
    legacy             bit default b'0' not null,
    constraint uc_combination
        unique (remediationValueId, criticality, rasBandId),
    constraint fk_rasband
        foreign key (rasBandId) references rasbands (id),
    constraint fk_remediation
        foreign key (remediationValueId) references remediationvalues (id)
)
    engine = InnoDB;

create table if not exists securitystandards
(
    id                       int auto_increment
        primary key,
    governanceAreaId         int              not null,
    subAreaId                int              not null,
    considerationId          int              not null,
    requirement              mediumtext       not null,
    originalSecurityPractice varchar(250)     not null,
    securityPractice         varchar(250)     not null,
    criticality              int              not null,
    owaspStandard            varchar(250)     null,
    shortDescription         mediumtext       not null,
    devCenterURL             mediumtext       null,
    longDescription          longtext         not null,
    isAdvisory               bit default b'0' not null,
    inScope                  bit default b'0' not null,
    gitlabURL                mediumtext       null,
    leg_mod_ReqId            int              null,
    legacy                   bit default b'0' not null,
    constraint fk_consideration
        foreign key (considerationId) references considerationareas (id),
    constraint fk_governancearea
        foreign key (governanceAreaId) references governanceareas (id),
    constraint fk_subarea
        foreign key (subAreaId) references governancesubareas (id)
)
    engine = InnoDB;

create table if not exists compensatingcontrols
(
    id               int auto_increment
        primary key,
    standardId       int           null,
    shortDescription varchar(512)  not null,
    longDescription  varchar(4096) null,
    constraint fk_compensatingcontrols_standardId_ss_id
        foreign key (standardId) references securitystandards (id)
            on update cascade on delete cascade
)
    engine = InnoDB;

create index securityStandards_idx
    on compensatingcontrols (standardId);

create table if not exists states
(
    id   int auto_increment
        primary key,
    name varchar(20) not null,
    constraint ix_pfStates_name_unique
        unique (name)
)
    engine = InnoDB;

create table if not exists assessments
(
    id              int auto_increment
        primary key,
    apiId           int                                not null,
    stateId         int                                not null,
    submittedDate   date                               not null,
    assessorId      int                                null,
    iteration       int                                null,
    buildID         varchar(255)                       null,
    certificationID varchar(255)                       null,
    intakeId        int                                not null,
    uniqueEval      int      default 0                 not null,
    importGuid      varchar(36)                        null,
    supersededById  int                                null,
    orgEnvId        int                                null,
    jiraId          varchar(255)                       null,
    dateAdded       datetime default CURRENT_TIMESTAMP not null,
    dateModified    datetime                           null,
    lastModifiedBy  varchar(45)                        null,
    constraint fk_assessments_apiid_apis_id
        foreign key (apiId) references apis (id)
            on update cascade on delete cascade,
    constraint fk_assessments_assessorId_contacts_id
        foreign key (assessorId) references contacts (id)
            on update cascade,
    constraint fk_assessments_intakeId_intakes_id
        foreign key (intakeId) references intakes (id)
            on update cascade,
    constraint fk_assessments_stateId_states_id
        foreign key (stateId) references states (id)
            on update cascade
)
    engine = InnoDB
    charset = utf8mb4;

create table if not exists assessmentresults
(
    id                    bigint auto_increment
        primary key,
    assessmentId          int                                not null,
    standardId            int                                not null,
    present               bit      default b'0'              not null,
    notes                 varchar(4096)                      null,
    compensatedSLAId      int                                null,
    completedDate         date                               null,
    finalSLAId            int                                null,
    dateInformed          date                               null,
    compensatingcontrolId int                                null,
    remediationStatusId   int                                null,
    dateAdded             datetime default CURRENT_TIMESTAMP not null,
    dateModified          datetime                           null,
    lastModifiedBy        varchar(45)                        null,
    initialSLAId          int                                null,
    constraint assessmentresults_remediationvalues_FK
        foreign key (initialSLAId) references remediationvalues (id),
    constraint fk_aresults_assessmentid_assessments_id
        foreign key (assessmentId) references assessments (id)
            on update cascade on delete cascade,
    constraint fk_aresults_compensatingcontrolId_cc_id
        foreign key (compensatingcontrolId) references compensatingcontrols (id)
            on update cascade on delete cascade,
    constraint fk_aresults_cslaid_rv_id
        foreign key (compensatedSLAId) references remediationvalues (id)
            on update cascade,
    constraint fk_aresults_fslaid_rv_id
        foreign key (finalSLAId) references remediationvalues (id)
            on update cascade,
    constraint fk_aresults_remediationStatusId
        foreign key (remediationStatusId) references remediationStatus (id),
    constraint fk_aresults_standardid_ss_id
        foreign key (standardId) references securitystandards (id)
)
    engine = InnoDB;

create index assessmentresults_assessmentId_IDX
    on assessmentresults (assessmentId, present);

create index assessmentresults_remediationvalues_FK_idx
    on assessmentresults (initialSLAId);

create index fk_aresults_compensatingcontrolId_cc_id_idx
    on assessmentresults (compensatingcontrolId);

create index fk_aresults_remediationStatusID_idx
    on assessmentresults (remediationStatusId);

create trigger assessmentresults_AFTER_UPDATE
    after update
    on assessmentresults
    for each row
BEGIN

    ########################################
# Moving the old records to history table
########################################

    INSERT INTO `api_assessment`.`assessmentresulthistory`
    (
        assessmentresultId,
        `assessmentId`,
        `standardId`,
        `present`,
        `notes`,
        `compensatedSLAId`,
        `completedDate`,
        `finalSLAId`,
        `dateInformed`,
        `compensatingcontrolId`,
        `dateAdded`,
        `dateModified`,
        `lastModifiedBy`,
        `initialSLAId`)
    VALUES
        (
            old.id,
            old.`assessmentId`,
            old.`standardId`,
            old.`present`,
            old.`notes`,
            old.`compensatedSLAId`,
            old.`completedDate`,
            old.`finalSLAId`,
            old.`dateInformed`,
            old.`compensatingcontrolId`,
            old.`dateAdded`,
            old.`dateModified`,
            old.`lastModifiedBy`,
            old.`initialSLAid`
        )
    ;

END;

create index assessments_supersededById_IDX
    on assessments (supersededById);

create trigger assessments_AFTER_UPDATE
    after update
    on assessments
    for each row
BEGIN

    ########################################
# Moving the old records to history table
########################################

    INSERT INTO `api_assessment`.`assessmenthistory`
    (`assessmentid`,
     `apiId`,
-- `evalDate`,
-- `consumerTypeId`,
-- `consumptionBreadthId`,
-- `dataSensitivityId`,
     `stateId`,
     `submittedDate`,
     `assessorId`,
     `iteration`,
     `buildID`,
     `certificationID`,
-- `dateInformed`,
     `intakeId`,
-- `notes`,
     `importGuid`,
     `supersededById`,
     `orgEnvId`,
     `jiraId`,
     `dateAdded`,
     `dateModified`,
     `lastModifiedBy`)
    VALUES
        (
            old.id,
            old.`apiId`,
-- old.`evalDate`,
-- old.`consumerTypeId`,
-- old.`consumptionBreadthId`,
-- old.`dataSensitivityId`,
            old.`stateId`,
            old.`submittedDate`,
            old.`assessorId`,
            old.`iteration`,
            old.`buildID`,
            old.`certificationID`,
-- old.`dateInformed`,
            old.`intakeId`,
-- old.`notes`,
            old.`importGuid`,
            old.`supersededById`,
            old.`orgEnvId`,
            old.`jiraId`,
            old.`dateAdded`,
            old.`dateModified`,
            old.`lastModifiedBy`
        );

END;

create table if not exists disputes
(
    id                 int auto_increment
        primary key,
    assessmentResultId bigint        not null,
    devTeamNotes       varchar(4096) not null,
    reviewNotes        varchar(4096) null,
    accepted           bit           null,
    constraint fk_disputes_assessmentResultId_asr_id
        foreign key (assessmentResultId) references assessmentresults (id)
            on update cascade on delete cascade
)
    engine = InnoDB;

create index assessmentResult_idx
    on disputes (assessmentResultId);

create table if not exists workflowstatus
(
    id   int auto_increment
        primary key,
    name varchar(20) not null,
    constraint ix_workflowStatus_name_unique
        unique (name)
)
    engine = InnoDB;

create table if not exists apiworkflow
(
    id               int auto_increment
        primary key,
    apiInventoryId   int                                not null,
    intakeId         int                                not null,
    assessmentId     int                                null,
    assignedTo       int                                not null,
    assignedBy       int                                not null,
    assignedOn       datetime                           not null,
    workflowstatusId int                                not null,
    assessorNotes    varchar(250)                       null,
    reviewerNotes    varchar(250)                       null,
    dateAdded        datetime default CURRENT_TIMESTAMP not null,
    dateModified     datetime                           null,
    lastModifiedBy   varchar(45)                        null,
    constraint fk_apiworkflow_contact_assignedBy
        foreign key (assignedBy) references contacts (id),
    constraint fk_apiworkflow_contact_assignedTo
        foreign key (assignedTo) references contacts (id),
    constraint fk_apiworkflow_contact_intakes
        foreign key (intakeId) references intakes (id),
    constraint fk_apiworkflow_contact_inventory
        foreign key (apiInventoryId) references apiInventory (id),
    constraint fk_apiworkflow_contact_workflowstatus
        foreign key (workflowstatusId) references workflowstatus (id)
)
    engine = InnoDB;

create index apiInventoryId_idx
    on apiworkflow (apiInventoryId);

create index assignedBy_idx
    on apiworkflow (assignedBy);

create index assignedTo_idx
    on apiworkflow (assignedTo);

create index intakeId_idx
    on apiworkflow (intakeId);

create index workflowstatusId_idx
    on apiworkflow (workflowstatusId);

