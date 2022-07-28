/****** Object:  Table [dbo].[SR_current]    Script Date: 11/1/2018 4:50:29 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE[dbo].[SR_current](
    [SKU]						[varchar](50) NULL,
    [Description]				[varchar](50) NULL,
    [EachesOrdered]				[varchar](50) NULL,
    [EachCost]					[varchar](50) NULL,
    [ExtendedCost]				[varchar](50) NULL,
    [DesiredRetail]				[varchar](50) NULL,
    [DateSubmitted]				[varchar](50) NULL,
    [ExtractDate]				[varchar](50) NULL,
    [ExpectedDeliveryDate]		[varchar](50) NULL,
    [OrderNumber]				[varchar](50) NULL,
    [RSC]						[varchar](50) NULL,
    [Backorder]					[varchar](50) NULL,
    [Comments]					[varchar](50) NULL,
    [CustomerOrder]				[varchar](50) NULL,
    [LogonID]					[varchar](50) NULL,
    [Column15]					[varchar](50) NULL
) ON [PRIMARY]
GO

