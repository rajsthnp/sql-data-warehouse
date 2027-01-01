create database datawarehouse;
if OBJECT_ID ('bronze.crm_cust_into','U') is not null
	drop table bronze.crm_cust_into;
create table bronze.crm_cust_into(
	cst_id int,
	cst_key nvarchar(50),
	cst_firstname nvarchar(50),
	cst_lastname nvarchar(50),
	cst_material_status nvarchar(50),
	cst_gndr nvarchar(50),
	cst_create_date date );


if object_id ('bronze.crm_prd_info','U') is not null
	drop table bronze.crm_prd_info
create table bronze.crm_prd_info(
	prd_id INT,
	prd_key	NVARCHAR(50),
	prd_nm nvarchar(50),
	prd_cost int,
	prd_line nvarchar(50),
	prd_start_dt datetime,
	prd_end_dt	datetime
);

if object_id('bronze.crm_sales_details','U') is not null
	drop table bronze.crm_sales_details
create table bronze.crm_sales_details(
	sls_ord_num nvarchar(50),
	sls_prd_key nvarchar(50),
	sls_cust_id int,
	sls_order_dt int,
	sls_ship_dt int,
	sls_due_dt int,
	sls_sales int,
	sls_quantity int,
	sls_price int
);


if object_id ('bronze.erp_loc_a101','U') is not null
	drop table bronze.erp_loc_a101
create table bronze.erp_loc_a101(
	cid nvarchar(50),
	cntry nvarchar(50)
);


if object_id('bronze.erp_cust_az12','U') is not null
	drop table bronze.erp_cust_az12
create table bronze.erp_cust_az12(
	cid nvarchar(50),
	bdate date,
	gen nvarchar(50)
);


if object_id('bronze.erp_px_cat_g1v2','U') is not null
	drop table bronze.erp_px_cat_g1v2
create table bronze.erp_px_cat_g1v2(
	id	nvarchar(50),
	cat	nvarchar(50),
	subcat	nvarchar(50),
	maintenance	nvarchar(50)
);
GO


GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN

    DECLARE @START_TIME DATETIME,
            @END_TIME DATETIME,
            @BATCH_START_TIME DATETIME,
            @BATCH_END_TIME DATETIME;
             
    BEGIN TRY

        SET @BATCH_START_TIME = GETDATE();

        PRINT '========================================';
        PRINT 'Loading the Bronze Layer';
        PRINT '========================================';

        PRINT '----------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '----------------------------------------';


        -- CRM Customer Information

        SET @START_TIME = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_cust_into';
        TRUNCATE TABLE bronze.crm_cust_into;

        PRINT '>> Inserting Data Into: bronze.crm_cust_into';

        BULK INSERT bronze.crm_cust_into
        FROM 'C:\Users\ACER\Documents\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @END_TIME = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(20))
            + ' Seconds';

        PRINT '>> ------------------------------------';


        -- CRM Product Information

        SET @START_TIME = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_prd_info';
        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT '>> Inserting Data Into: bronze.crm_prd_info';

        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\ACER\Documents\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @END_TIME = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(20))
            + ' Seconds';

        PRINT '>> ------------------------------------';


        -- CRM Sales Details

        SET @START_TIME = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> Inserting Data Into: bronze.crm_sales_details';

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\ACER\Documents\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @END_TIME = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(20))
            + ' Seconds';

        PRINT '>> ------------------------------------';


        PRINT '----------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '----------------------------------------';


        -- ERP Customer Information

        SET @START_TIME = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_cust_az12';
        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> Inserting Data Into: bronze.erp_cust_az12';

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\ACER\Documents\sql-data-warehouse-project-main\01_datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @END_TIME = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(20))
            + ' Seconds';

        PRINT '>> ------------------------------------';


        -- ERP Location Information

        SET @START_TIME = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_loc_a101';
        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> Inserting Data Into: bronze.erp_loc_a101';

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\ACER\Documents\sql-data-warehouse-project-main\01_datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @END_TIME = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(20))
            + ' Seconds';

        PRINT '>> ------------------------------------';


        -- ERP Product Category Information

        SET @START_TIME = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\ACER\Documents\sql-data-warehouse-project-main\01_datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @END_TIME = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(20))
            + ' Seconds';

        PRINT '>> ------------------------------------';


        SET @BATCH_END_TIME = GETDATE();

        PRINT '========================================';
        PRINT 'Bronze Layer Loading Completed';
        PRINT '>> Total Load Duration: ' +
            CAST(DATEDIFF(SECOND, @BATCH_START_TIME, @BATCH_END_TIME) AS NVARCHAR(20))
            + ' Seconds';
        PRINT '========================================';

    END TRY

    BEGIN CATCH

        PRINT '========================================';
        PRINT 'ERROR OCCURRED DURING BRONZE LAYER LOADING';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: ' +
            CAST(ERROR_NUMBER() AS NVARCHAR(20));

        PRINT 'Error State: ' +
            CAST(ERROR_STATE() AS NVARCHAR(20));

        PRINT 'Error Line: ' +
            CAST(ERROR_LINE() AS NVARCHAR(20));

        PRINT '========================================';

        THROW;

    END CATCH;

END;
GO

EXEC bronze.load_bronze;


