USE [master]
GO
/****** Object:  Database [shop_db]    Script Date: 9/25/25 3:35:38PM ******/
CREATE DATABASE [shop_db]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'shop_db', FILENAME = N'/var/opt/mssql/data/shop_db.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'shop_db_log', FILENAME = N'/var/opt/mssql/data/shop_db_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [shop_db].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [shop_db] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [shop_db] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [shop_db] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [shop_db] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [shop_db] SET ARITHABORT OFF 
GO
ALTER DATABASE [shop_db] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [shop_db] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [shop_db] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [shop_db] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [shop_db] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [shop_db] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [shop_db] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [shop_db] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [shop_db] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [shop_db] SET  ENABLE_BROKER 
GO
ALTER DATABASE [shop_db] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [shop_db] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [shop_db] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [shop_db] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [shop_db] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [shop_db] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [shop_db] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [shop_db] SET RECOVERY FULL 
GO
ALTER DATABASE [shop_db] SET  MULTI_USER 
GO
ALTER DATABASE [shop_db] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [shop_db] SET DB_CHAINING OFF 
GO
ALTER DATABASE [shop_db] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [shop_db] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [shop_db] SET DELAYED_DURABILITY = DISABLED 
GO
EXEC sys.sp_db_vardecimal_storage_format N'shop_db', N'ON'
GO
ALTER DATABASE [shop_db] SET QUERY_STORE = ON
GO
ALTER DATABASE [shop_db] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO)
GO
USE [shop_db]
GO
ALTER DATABASE SCOPED CONFIGURATION SET ACCELERATED_PLAN_FORCING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ASYNC_STATS_UPDATE_WAIT_AT_LOW_PRIORITY = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET BATCH_MODE_ADAPTIVE_JOINS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET BATCH_MODE_MEMORY_GRANT_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET BATCH_MODE_ON_ROWSTORE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET CE_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET DEFERRED_COMPILATION_TV = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET DOP_FEEDBACK = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET DW_COMPATIBILITY_LEVEL = 0;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ELEVATE_ONLINE = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ELEVATE_RESUMABLE = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET EXEC_QUERY_STATS_FOR_SCALAR_FUNCTIONS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET FORCE_SHOWPLAN_RUNTIME_PARAMETER_COLLECTION = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET GLOBAL_TEMPORARY_TABLE_AUTO_DROP = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET IDENTITY_CACHE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET INTERLEAVED_EXECUTION_TVF = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ISOLATE_SECURITY_POLICY_CARDINALITY = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LAST_QUERY_PLAN_STATS = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LEDGER_DIGEST_STORAGE_ENDPOINT = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LEGACY_CARDINALITY_ESTIMATION = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET LEGACY_CARDINALITY_ESTIMATION = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LIGHTWEIGHT_QUERY_PROFILING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET MAXDOP = 0;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET MAXDOP = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET MEMORY_GRANT_FEEDBACK_PERCENTILE_GRANT = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET MEMORY_GRANT_FEEDBACK_PERSISTENCE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET OPTIMIZE_FOR_AD_HOC_WORKLOADS = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET OPTIMIZED_PLAN_FORCING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PARAMETER_SENSITIVE_PLAN_OPTIMIZATION = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PARAMETER_SNIFFING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET PARAMETER_SNIFFING = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PAUSED_RESUMABLE_INDEX_ABORT_DURATION_MINUTES = 1440;
GO
ALTER DATABASE SCOPED CONFIGURATION SET QUERY_OPTIMIZER_HOTFIXES = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET QUERY_OPTIMIZER_HOTFIXES = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ROW_MODE_MEMORY_GRANT_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET TSQL_SCALAR_UDF_INLINING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET VERBOSE_TRUNCATION_WARNINGS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET XTP_PROCEDURE_EXECUTION_STATISTICS = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET XTP_QUERY_EXECUTION_STATISTICS = OFF;
GO
USE [shop_db]
GO
/****** Object:  Synonym [dbo].[orderitems]    Script Date: 9/25/25 3:35:38PM ******/
CREATE SYNONYM [dbo].[orderitems] FOR [dbo].[order_items]
GO
/****** Object:  Table [dbo].[addresses]    Script Date: 9/25/25 3:35:38PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[addresses](
	[address_id] [int] IDENTITY(1,1) NOT NULL,
	[customer_id] [int] NOT NULL,
	[line1] [nvarchar](200) NOT NULL,
	[line2] [nvarchar](200) NULL,
	[city] [nvarchar](100) NOT NULL,
	[state] [nvarchar](100) NOT NULL,
	[postal_code] [nvarchar](50) NULL,
	[country] [nvarchar](100) NOT NULL,
	[is_default] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[address_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[customers]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[customers](
	[customerId] [int] IDENTITY(1,1) NOT NULL,
	[first_name] [nvarchar](50) NOT NULL,
	[last_name] [nvarchar](50) NOT NULL,
	[email] [nvarchar](75) NOT NULL,
	[phone] [nvarchar](30) NULL,
	[created_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[customerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[order_items]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[order_items](
	[order_item_id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [int] NOT NULL,
	[product_id] [int] NOT NULL,
	[quantity] [int] NOT NULL,
	[unit_price] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[order_item_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[orders]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[orders](
	[order_id] [int] IDENTITY(1,1) NOT NULL,
	[customer_id] [int] NOT NULL,
	[shipping_add_id] [int] NOT NULL,
	[order_status] [nvarchar](30) NOT NULL,
	[ordered_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[order_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[products]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[products](
	[product_id] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](150) NOT NULL,
	[sku] [nvarchar](50) NOT NULL,
	[price] [decimal](10, 2) NOT NULL,
	[active] [bit] NOT NULL,
	[created_at] [datetime2](0) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET IDENTITY_INSERT [dbo].[addresses] ON 

INSERT [dbo].[addresses] ([address_id], [customer_id], [line1], [line2], [city], [state], [postal_code], [country], [is_default]) VALUES (2, 1, N'123 Market St', NULL, N'San Francisco', N'CA', N'94105', N'USA', 1)
INSERT [dbo].[addresses] ([address_id], [customer_id], [line1], [line2], [city], [state], [postal_code], [country], [is_default]) VALUES (3, 2, N'45 King St', NULL, N'Seattle', N'WA', N'98101', N'USA', 0)
INSERT [dbo].[addresses] ([address_id], [customer_id], [line1], [line2], [city], [state], [postal_code], [country], [is_default]) VALUES (4, 3, N'8 MG Road', NULL, N'Bengaluru', N'KA', N'560001', N'India', 1)
INSERT [dbo].[addresses] ([address_id], [customer_id], [line1], [line2], [city], [state], [postal_code], [country], [is_default]) VALUES (5, 4, N'Calle 10 #20-30', NULL, N'Medellín', N'ANT', N'050021', N'Colombia', 1)
INSERT [dbo].[addresses] ([address_id], [customer_id], [line1], [line2], [city], [state], [postal_code], [country], [is_default]) VALUES (6, 2, N'123 Main Street', NULL, N'San Francisco', N'CA', N'94105', N'USA', 1)
SET IDENTITY_INSERT [dbo].[addresses] OFF
SET IDENTITY_INSERT [dbo].[customers] ON 

INSERT [dbo].[customers] ([customerId], [first_name], [last_name], [email], [phone], [created_at]) VALUES (1, N'Jane', N'Doe', N'jane@example.com', N'+1-555-0101', CAST(N'2025-09-24T00:34:23.0000000' AS DateTime2))
INSERT [dbo].[customers] ([customerId], [first_name], [last_name], [email], [phone], [created_at]) VALUES (2, N'John', N'Smith', N'john@example.com', N'+1-555-0102', CAST(N'2025-09-24T00:34:23.0000000' AS DateTime2))
INSERT [dbo].[customers] ([customerId], [first_name], [last_name], [email], [phone], [created_at]) VALUES (3, N'Asha', N'Kumar', N'asha@example.com', N'+1-555-0103', CAST(N'2025-09-24T00:34:23.0000000' AS DateTime2))
INSERT [dbo].[customers] ([customerId], [first_name], [last_name], [email], [phone], [created_at]) VALUES (4, N'Miguel', N'Lopez', N'miguel@example.com', N'+1-555-0104', CAST(N'2025-09-24T00:34:23.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[customers] OFF
SET IDENTITY_INSERT [dbo].[order_items] ON 

INSERT [dbo].[order_items] ([order_item_id], [order_id], [product_id], [quantity], [unit_price]) VALUES (4, 20, 1, 3, CAST(49.99 AS Decimal(10, 2)))
INSERT [dbo].[order_items] ([order_item_id], [order_id], [product_id], [quantity], [unit_price]) VALUES (5, 21, 1, 7, CAST(49.99 AS Decimal(10, 2)))
INSERT [dbo].[order_items] ([order_item_id], [order_id], [product_id], [quantity], [unit_price]) VALUES (6, 23, 1, 1, CAST(49.99 AS Decimal(10, 2)))
INSERT [dbo].[order_items] ([order_item_id], [order_id], [product_id], [quantity], [unit_price]) VALUES (7, 24, 1, 1, CAST(49.99 AS Decimal(10, 2)))
INSERT [dbo].[order_items] ([order_item_id], [order_id], [product_id], [quantity], [unit_price]) VALUES (8, 31, 1, 1, CAST(49.99 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[order_items] OFF
SET IDENTITY_INSERT [dbo].[orders] ON 

INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (9, 2, 2, N'Shipped', CAST(N'2025-09-24T00:53:13.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (10, 3, 3, N'Delivered', CAST(N'2025-09-24T00:53:13.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (11, 4, 4, N'Pending', CAST(N'2025-09-24T00:53:13.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (12, 1, 2, N'Paid', CAST(N'2025-09-24T01:13:24.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (13, 2, 3, N'Shipped', CAST(N'2025-09-24T01:13:24.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (14, 3, 4, N'Delivered', CAST(N'2025-09-24T01:13:24.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (20, 1, 2, N'Pending', CAST(N'2025-09-24T23:08:28.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (21, 1, 2, N'Pending', CAST(N'2025-09-24T23:23:21.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (23, 1, 2, N'Pending', CAST(N'2025-09-24T23:50:14.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (24, 1, 2, N'Pending', CAST(N'2025-09-25T00:10:03.0000000' AS DateTime2))
INSERT [dbo].[orders] ([order_id], [customer_id], [shipping_add_id], [order_status], [ordered_at]) VALUES (31, 1, 2, N'Pending', CAST(N'2025-09-25T02:10:44.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[orders] OFF
SET IDENTITY_INSERT [dbo].[products] ON 

INSERT [dbo].[products] ([product_id], [name], [sku], [price], [active], [created_at]) VALUES (1, N'Keyboard', N'SKU-KB-001', CAST(49.99 AS Decimal(10, 2)), 1, CAST(N'2025-09-24T00:31:48.0000000' AS DateTime2))
INSERT [dbo].[products] ([product_id], [name], [sku], [price], [active], [created_at]) VALUES (2, N'Mouse', N'SKU-MS-001', CAST(29.99 AS Decimal(10, 2)), 1, CAST(N'2025-09-24T00:31:48.0000000' AS DateTime2))
INSERT [dbo].[products] ([product_id], [name], [sku], [price], [active], [created_at]) VALUES (3, N'USB-C Hub', N'SKU-HB-001', CAST(69.99 AS Decimal(10, 2)), 1, CAST(N'2025-09-24T00:31:48.0000000' AS DateTime2))
INSERT [dbo].[products] ([product_id], [name], [sku], [price], [active], [created_at]) VALUES (4, N'27" Monitor', N'SKU-MN-027', CAST(199.00 AS Decimal(10, 2)), 1, CAST(N'2025-09-24T00:31:48.0000000' AS DateTime2))
INSERT [dbo].[products] ([product_id], [name], [sku], [price], [active], [created_at]) VALUES (5, N'Laptop Stand', N'SKU-LS-001', CAST(39.50 AS Decimal(10, 2)), 1, CAST(N'2025-09-24T00:31:48.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[products] OFF
SET ANSI_PADDING ON

GO
/****** Object:  Index [UQ__customer__AB6E616414A2777F]    Script Date: 9/25/25 3:35:41PM ******/
ALTER TABLE [dbo].[customers] ADD UNIQUE NONCLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [UQ__products__DDDF4BE7AA2979AE]    Script Date: 9/25/25 3:35:41PM ******/
ALTER TABLE [dbo].[products] ADD UNIQUE NONCLUSTERED 
(
	[sku] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[addresses] ADD  DEFAULT ((0)) FOR [is_default]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[orders] ADD  DEFAULT (N'Pending') FOR [order_status]
GO
ALTER TABLE [dbo].[orders] ADD  DEFAULT (sysutcdatetime()) FOR [ordered_at]
GO
ALTER TABLE [dbo].[products] ADD  DEFAULT ((1)) FOR [active]
GO
ALTER TABLE [dbo].[products] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[addresses]  WITH CHECK ADD  CONSTRAINT [FK_Addresses_Customers] FOREIGN KEY([customer_id])
REFERENCES [dbo].[customers] ([customerId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[addresses] CHECK CONSTRAINT [FK_Addresses_Customers]
GO
ALTER TABLE [dbo].[order_items]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Orders] FOREIGN KEY([order_id])
REFERENCES [dbo].[orders] ([order_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[order_items] CHECK CONSTRAINT [FK_OrderItems_Orders]
GO
ALTER TABLE [dbo].[order_items]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Products] FOREIGN KEY([product_id])
REFERENCES [dbo].[products] ([product_id])
GO
ALTER TABLE [dbo].[order_items] CHECK CONSTRAINT [FK_OrderItems_Products]
GO
ALTER TABLE [dbo].[orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Addresses] FOREIGN KEY([shipping_add_id])
REFERENCES [dbo].[addresses] ([address_id])
GO
ALTER TABLE [dbo].[orders] CHECK CONSTRAINT [FK_Orders_Addresses]
GO
ALTER TABLE [dbo].[orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Customers] FOREIGN KEY([customer_id])
REFERENCES [dbo].[customers] ([customerId])
GO
ALTER TABLE [dbo].[orders] CHECK CONSTRAINT [FK_Orders_Customers]
GO
ALTER TABLE [dbo].[order_items]  WITH CHECK ADD  CONSTRAINT [CK_OrderItems_Qty_Positive] CHECK  (([quantity]>(0)))
GO
ALTER TABLE [dbo].[order_items] CHECK CONSTRAINT [CK_OrderItems_Qty_Positive]
GO
/****** Object:  StoredProcedure [dbo].[usp_add_or_update_order_item]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_add_or_update_order_item]
    @order_id   INT,
    @product_id INT,
    @quantity   INT        -- uses the actual column name 'quantity'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    ----------------------------------------------------------------------
    -- Basic validation
    ----------------------------------------------------------------------
    IF @quantity IS NULL OR @quantity <= 0
        THROW 50010, 'Quantity must be a positive integer.', 1;

    IF NOT EXISTS (SELECT 1 FROM dbo.orders WHERE order_id = @order_id)
        THROW 50011, 'Order not found.', 1;

    IF NOT EXISTS (SELECT 1 FROM dbo.products WHERE product_id = @product_id AND active = 1)
        THROW 50012, 'Product not found or inactive.', 1;

    ----------------------------------------------------------------------
    -- Transaction handling that plays well with nesting
    ----------------------------------------------------------------------
    DECLARE @startedTran BIT = 0;

    IF @@TRANCOUNT = 0
    BEGIN
        SET @startedTran = 1;
        BEGIN TRAN;
    END
    ELSE
    BEGIN
        SAVE TRAN usp_add_or_update_order_item_sp;
    END

    BEGIN TRY
        ------------------------------------------------------------------
        -- Upsert into dbo.order_items
        --   - If row exists: update quantity and refresh unit_price
        --   - If not: insert with current product price
        ------------------------------------------------------------------
        DECLARE @current_price DECIMAL(18,2);

        SELECT @current_price = price
        FROM dbo.products
        WHERE product_id = @product_id;

        IF EXISTS (
            SELECT 1
            FROM dbo.order_items
            WHERE order_id = @order_id AND product_id = @product_id
        )
        BEGIN
            UPDATE dbo.order_items
            SET quantity   = @quantity,        -- <-- column is 'quantity'
                unit_price = @current_price
            WHERE order_id = @order_id
              AND product_id = @product_id;
        END
        ELSE
        BEGIN
            INSERT INTO dbo.order_items (order_id, product_id, quantity, unit_price)
            VALUES (@order_id, @product_id, @quantity, @current_price);
        END

        ------------------------------------------------------------------
        -- Commit only if we started the transaction
        ------------------------------------------------------------------
        IF @startedTran = 1
            COMMIT;

        ------------------------------------------------------------------
        -- Return: order summary (with recalculated total) + the updated line
        ------------------------------------------------------------------
        ;WITH lines AS (
            SELECT
                oi.order_id,
                oi.product_id,
                oi.quantity,
                oi.unit_price,
                line_total = CAST(oi.quantity * oi.unit_price AS DECIMAL(18,2))
            FROM dbo.order_items oi
            WHERE oi.order_id = @order_id
        )
        SELECT
            o.order_id,
            o.customer_id,
            o.shipping_add_id,
            o.order_status,
            o.ordered_at,
            order_total = CAST(SUM(l.line_total) AS DECIMAL(18,2))
        FROM dbo.orders o
        JOIN lines l ON l.order_id = o.order_id
        GROUP BY
            o.order_id, o.customer_id, o.shipping_add_id, o.order_status, o.ordered_at;

        SELECT
            oi.order_id,
            oi.product_id,
            oi.quantity,                                   -- <-- returns 'quantity'
            oi.unit_price,
            CAST(oi.quantity * oi.unit_price AS DECIMAL(18,2)) AS line_total
        FROM dbo.order_items oi
        WHERE oi.order_id = @order_id
          AND oi.product_id = @product_id;

        RETURN;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
        BEGIN
            IF @startedTran = 1
                ROLLBACK;
            ELSE
                ROLLBACK TRAN usp_add_or_update_order_item_sp;
        END;

        DECLARE @errnum   INT = ERROR_NUMBER(),
                @severity INT = ERROR_SEVERITY(),
                @state    INT = ERROR_STATE(),
                @line     INT = ERROR_LINE(),
                @proc     NVARCHAR(200) = ERROR_PROCEDURE(),
                @msg      NVARCHAR(4000) = ERROR_MESSAGE();

        ;THROW @errnum, @msg, 1;
    END CATCH
END

GO
/****** Object:  StoredProcedure [dbo].[usp_create_order]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_create_order]
    @customer_id      INT,
    @shipping_add_id  INT = NULL,
    @order_status     NVARCHAR(30),
    @items_json       NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    ----------------------------------------------------------------------
    -- Parse JSON -> table variable
    ----------------------------------------------------------------------
    DECLARE @items TABLE (
        product_id INT NOT NULL,
        quantity   INT NOT NULL CHECK (quantity > 0)
    );

    INSERT INTO @items(product_id, quantity)
    SELECT
        CAST(j.[product_id] AS INT),
        CAST(j.[quantity]   AS INT)
    FROM OPENJSON(@items_json)
         WITH (product_id INT '$.product_id',
               quantity   INT '$.quantity') AS j;

    IF NOT EXISTS (SELECT 1 FROM @items)
    BEGIN
        THROW 50001, 'No items supplied.', 1;
    END;

    ----------------------------------------------------------------------
    -- Transaction handling that plays well with nesting
    ----------------------------------------------------------------------
    DECLARE @startedTran BIT = 0;

    IF @@TRANCOUNT = 0
    BEGIN
        SET @startedTran = 1;
        BEGIN TRAN;
    END
    ELSE
    BEGIN
        SAVE TRAN usp_create_order_sp;
    END

    BEGIN TRY
        ------------------------------------------------------------------
        -- Insert order header
        ------------------------------------------------------------------
        DECLARE @order_id INT;

        INSERT INTO dbo.orders(customer_id, shipping_add_id, order_status)
        VALUES (@customer_id, @shipping_add_id, @order_status);

        SET @order_id = SCOPE_IDENTITY();

        ------------------------------------------------------------------
        -- Insert items (copy current price from products)
        ------------------------------------------------------------------
        INSERT INTO dbo.order_items(order_id, product_id, quantity, unit_price)
        SELECT
            @order_id,
            i.product_id,
            i.quantity,
            p.price
        FROM @items AS i
        JOIN dbo.products AS p
              ON p.product_id = i.product_id
        WHERE p.active = 1;

        IF @@ROWCOUNT = 0
            THROW 50002, 'No valid products were found for the supplied items.', 1;

        ------------------------------------------------------------------
        -- Commit only if we started the transaction
        ------------------------------------------------------------------
        IF @startedTran = 1
            COMMIT;

        ------------------------------------------------------------------
        -- Return result sets AFTER the commit to avoid holding locks
        ------------------------------------------------------------------
        ;WITH lines AS (
            SELECT
                oi.order_id,
                oi.product_id,
                oi.quantity,
                oi.unit_price,
                line_total = CAST(oi.quantity * oi.unit_price AS DECIMAL(18,2))
            FROM dbo.order_items oi
            WHERE oi.order_id = @order_id
        )
        SELECT
            o.order_id,
            o.customer_id,
            o.shipping_add_id,
            o.order_status,
            o.ordered_at,
            order_total = CAST(SUM(l.line_total) AS DECIMAL(18,2))
        FROM dbo.orders o
        JOIN lines l ON l.order_id = o.order_id
        GROUP BY
            o.order_id, o.customer_id, o.shipping_add_id, o.order_status, o.ordered_at;

        SELECT order_id, product_id, quantity AS qty, unit_price,
               CAST(quantity * unit_price AS DECIMAL(18,2)) AS line_total
        FROM dbo.order_items
        WHERE order_id = @order_id;

        RETURN;
    END TRY
    BEGIN CATCH
        DECLARE @errnum   INT = ERROR_NUMBER(),
                @errmsg   NVARCHAR(4000) = ERROR_MESSAGE(),
                @errsev   INT = ERROR_SEVERITY(),
                @errstate INT = ERROR_STATE();

        -- Roll back only what we own
        IF XACT_STATE() <> 0
        BEGIN
            IF @startedTran = 1
                ROLLBACK;
            ELSE
                ROLLBACK TRAN usp_create_order_sp;
        END

        -- Compute a user error number, then THROW it
        DECLARE @thrownum INT = CASE WHEN @errnum < 50000 THEN 50003 ELSE @errnum END;
        THROW @thrownum, @errmsg, @errstate;
    END CATCH
END

GO
/****** Object:  StoredProcedure [dbo].[usp_get_order]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_get_order]
  @order_id INT
AS
BEGIN
  SET NOCOUNT ON;

  IF NOT EXISTS (SELECT 1 FROM dbo.orders WHERE order_id = @order_id)
    THROW 50031, 'Invalid order_id.', 1;

  SELECT o.order_id, o.customer_id, o.shipping_add_id, o.order_status, o.ordered_at,
         SUM(oi.qty * oi.unit_price) AS order_total
  FROM dbo.orders o
  LEFT JOIN dbo.orderitems oi ON oi.order_id = o.order_id
  WHERE o.order_id = @order_id
  GROUP BY o.order_id, o.customer_id, o.shipping_add_id, o.order_status, o.ordered_at;

  SELECT oi.order_id, oi.product_id, p.name AS product_name, oi.qty, oi.unit_price,
         (oi.qty * oi.unit_price) AS line_total
  FROM dbo.orderitems oi
  JOIN dbo.products p ON p.product_id = oi.product_id
  WHERE oi.order_id = @order_id
  ORDER BY oi.order_id, oi.product_id;
END

GO
/****** Object:  StoredProcedure [dbo].[usp_list_orders]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- EXEC dbo.usp_list_orders 
--     @customer_id = 2,
--     @status      = 'Pending',
--     @page        = 2,
--     @page_size   = 10;

CREATE   PROCEDURE [dbo].[usp_list_orders]
  @customer_id   INT           = NULL,
  @status        NVARCHAR(30)  = NULL,
  @page          INT           = 1,
  @page_size     INT           = 20
AS
BEGIN
  SET NOCOUNT ON;

  IF @page < 1 SET @page = 1;
  IF @page_size < 1 SET @page_size = 20;

  ;WITH base AS (
    SELECT
      o.order_id,
      o.customer_id,
      o.shipping_add_id,
      o.order_status,
      o.ordered_at,
      CAST(ISNULL(SUM(oi.quantity * oi.unit_price), 0.00) AS DECIMAL(18,2)) AS order_total
    FROM dbo.orders AS o
    LEFT JOIN dbo.order_items AS oi           -- fixed table name
      ON oi.order_id = o.order_id
    WHERE
      (@customer_id IS NULL OR o.customer_id = @customer_id)
      AND (@status IS NULL OR o.order_status = @status)
    GROUP BY
      o.order_id, o.customer_id, o.shipping_add_id, o.order_status, o.ordered_at
  )
  SELECT
    order_id, customer_id, shipping_add_id, order_status, ordered_at, order_total
  FROM base
  ORDER BY ordered_at DESC, order_id DESC
  OFFSET (@page - 1) * @page_size ROWS
  FETCH NEXT @page_size ROWS ONLY;

  -- total rows for pagination (same filters as above)
  SELECT COUNT(*) AS total_rows
  FROM dbo.orders AS o
  WHERE
    (@customer_id IS NULL OR o.customer_id = @customer_id)
    AND (@status IS NULL OR o.order_status = @status);
END

GO
/****** Object:  StoredProcedure [dbo].[usp_update_order_status]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_update_order_status]
  @order_id     INT,
  @new_status   NVARCHAR(30)
AS
BEGIN
  SET NOCOUNT ON;

  IF NOT EXISTS (SELECT 1 FROM dbo.orders WHERE order_id = @order_id)
    THROW 50021, 'Invalid order_id.', 1;

  DECLARE @old NVARCHAR(30) = (SELECT order_status FROM dbo.orders WHERE order_id = @order_id);

  -- Simple guard: prevent Delivered → any other, and Cancelled → any other
  IF (@old = N'Delivered' OR @old = N'Cancelled') AND @new_status NOT IN (N'Delivered', N'Cancelled')
    THROW 50022, 'Cannot change status from final state.', 1;

  UPDATE dbo.orders SET order_status = @new_status WHERE order_id = @order_id;

  SELECT order_id, order_status FROM dbo.orders WHERE order_id = @order_id;
END

GO
/****** Object:  StoredProcedure [dbo].[usp_upsert_address]    Script Date: 9/25/25 3:35:41PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[usp_upsert_address]
  @customer_id INT,
  @line1 NVARCHAR(200),
  @city  NVARCHAR(100),
  @state NVARCHAR(100) = NULL,
  @postal_code NVARCHAR(50) = NULL,
  @country NVARCHAR(100),
  @is_default BIT = 0
AS
BEGIN
  SET NOCOUNT ON;

  IF NOT EXISTS (SELECT 1 FROM dbo.customers WHERE customerId = @customer_id)
    THROW 50041, 'Invalid customer_id.', 1;

  DECLARE @address_id INT = (
    SELECT TOP 1 address_id
    FROM dbo.addresses
    WHERE customer_id=@customer_id AND line1=@line1 AND city=@city AND COALESCE(state,'')=COALESCE(@state,'')
      AND COALESCE(postal_code,'')=COALESCE(@postal_code,'') AND country=@country
    ORDER BY address_id
  );

  IF @address_id IS NULL
  BEGIN
    INSERT dbo.addresses (customer_id, line1, city, state, postal_code, country, is_default)
    VALUES (@customer_id, @line1, @city, @state, @postal_code, @country, @is_default);
    SET @address_id = SCOPE_IDENTITY();
  END
  ELSE
  BEGIN
    UPDATE dbo.addresses
      SET is_default = @is_default
    WHERE address_id = @address_id;
  END

  -- If we set a default, unset others for this customer
  IF @is_default = 1
    UPDATE dbo.addresses
      SET is_default = 0
    WHERE customer_id = @customer_id AND address_id <> @address_id;

  SELECT @address_id AS address_id;
END

GO
USE [master]
GO
ALTER DATABASE [shop_db] SET  READ_WRITE 
GO
