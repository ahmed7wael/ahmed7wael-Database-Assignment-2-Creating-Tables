USE [BidNile];
GO

ALTER TABLE [Auctions].[Auction] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Auctions].[Bid] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Catalogue].[Category] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Catalogue].[Item] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Catalogue].[ItemPhoto] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Marketing].[AuctionMember] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Members].[City] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Members].[Member] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Members].[Wallet] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Warehouses].[Employee] NOCHECK CONSTRAINT ALL;
ALTER TABLE [Warehouses].[Warehouse] NOCHECK CONSTRAINT ALL;
GO

SET IDENTITY_INSERT [Auctions].[Auction] ON;
INSERT INTO [Auctions].[Auction] ([ID], [ItemCode], [StartingPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (1, 2, 2500.00, 3000.00, 50.00, '2026-11-20T10:00:00.0000000+02:00', '2026-11-20T18:00:00.0000000+02:00', N'Ended', NULL);
INSERT INTO [Auctions].[Auction] ([ID], [ItemCode], [StartingPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (2, 3, 1800.00, NULL, 50.00, '2026-11-21T11:00:00.0000000+02:00', '2026-11-21T19:00:00.0000000+02:00', N'Live', 2500.00);
INSERT INTO [Auctions].[Auction] ([ID], [ItemCode], [StartingPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (3, 4, 300.00, 500.00, 10.00, '2026-11-22T12:00:00.0000000+03:00', '2026-11-22T20:00:00.0000000+03:00', N'PendingReview', NULL);
INSERT INTO [Auctions].[Auction] ([ID], [ItemCode], [StartingPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (4, 5, 4200.00, NULL, 100.00, '2026-11-23T14:00:00.0000000+02:00', '2026-11-23T22:00:00.0000000+02:00', N'Draft', 5500.00);
INSERT INTO [Auctions].[Auction] ([ID], [ItemCode], [StartingPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (5, 6, 900.00, 1100.00, 25.00, '2026-11-24T16:00:00.0000000+03:00', '2026-11-25T00:00:00.0000000+03:00', N'Cancelled', NULL);
SET IDENTITY_INSERT [Auctions].[Auction] OFF;
GO

SET IDENTITY_INSERT [Auctions].[Bid] ON;
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (1, 1, '4822ae24-28c3-4cd6-8325-17e62b630ac1', 2550.00, '2026-11-20T10:05:00.0000000', N'192.0.2.10');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (2, 1, 'fc0af236-d57c-4457-a30c-2492c6e392ce', 2600.00, '2026-11-20T10:10:00.0000000', N'192.0.2.11');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (3, 1, 'c4fe6825-379c-4a8b-9c38-5196db3a2e75', 2650.00, '2026-11-20T10:15:00.0000000', N'192.0.2.12');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (4, 1, '1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', 2700.00, '2026-11-20T10:20:00.0000000', N'192.0.2.13');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (5, 1, '9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', 2750.00, '2026-11-20T10:25:00.0000000', N'192.0.2.14');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (6, 1, 'adf4b635-7c98-48cf-adeb-99b6a776b7be', 2800.00, '2026-11-20T10:30:00.0000000', N'192.0.2.15');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (7, 1, '6f4718ee-6667-4472-8c62-a18f80f2623f', 2850.00, '2026-11-20T10:35:00.0000000', N'192.0.2.16');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (8, 1, 'b265c292-d677-42cc-8829-ac6e7cb43752', 2900.00, '2026-11-20T10:40:00.0000000', N'192.0.2.17');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (9, 2, '4822ae24-28c3-4cd6-8325-17e62b630ac1', 1850.00, '2026-11-20T11:05:00.0000000', N'192.0.2.10');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (10, 2, 'fc0af236-d57c-4457-a30c-2492c6e392ce', 1900.00, '2026-11-20T11:10:00.0000000', N'192.0.2.11');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (11, 2, 'c4fe6825-379c-4a8b-9c38-5196db3a2e75', 1950.00, '2026-11-20T11:15:00.0000000', N'192.0.2.12');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (12, 2, '1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', 2000.00, '2026-11-20T11:20:00.0000000', N'192.0.2.13');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (13, 2, '9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', 2050.00, '2026-11-20T11:25:00.0000000', N'192.0.2.14');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (14, 2, 'adf4b635-7c98-48cf-adeb-99b6a776b7be', 2100.00, '2026-11-20T11:30:00.0000000', N'192.0.2.15');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (15, 2, '6f4718ee-6667-4472-8c62-a18f80f2623f', 2150.00, '2026-11-20T11:35:00.0000000', N'192.0.2.16');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (16, 2, 'b265c292-d677-42cc-8829-ac6e7cb43752', 2200.00, '2026-11-20T11:40:00.0000000', N'192.0.2.17');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (17, 3, '4822ae24-28c3-4cd6-8325-17e62b630ac1', 350.00, '2026-11-20T12:05:00.0000000', N'192.0.2.10');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (18, 3, 'fc0af236-d57c-4457-a30c-2492c6e392ce', 400.00, '2026-11-20T12:10:00.0000000', N'192.0.2.11');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (19, 3, 'c4fe6825-379c-4a8b-9c38-5196db3a2e75', 450.00, '2026-11-20T12:15:00.0000000', N'192.0.2.12');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (20, 3, '1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', 500.00, '2026-11-20T12:20:00.0000000', N'192.0.2.13');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (21, 3, '9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', 550.00, '2026-11-20T12:25:00.0000000', N'192.0.2.14');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (22, 3, 'adf4b635-7c98-48cf-adeb-99b6a776b7be', 600.00, '2026-11-20T12:30:00.0000000', N'192.0.2.15');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (23, 3, '6f4718ee-6667-4472-8c62-a18f80f2623f', 650.00, '2026-11-20T12:35:00.0000000', N'192.0.2.16');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (24, 3, 'b265c292-d677-42cc-8829-ac6e7cb43752', 700.00, '2026-11-20T12:40:00.0000000', N'192.0.2.17');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (25, 4, '4822ae24-28c3-4cd6-8325-17e62b630ac1', 4250.00, '2026-11-20T13:05:00.0000000', N'192.0.2.10');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (26, 4, 'fc0af236-d57c-4457-a30c-2492c6e392ce', 4300.00, '2026-11-20T13:10:00.0000000', N'192.0.2.11');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (27, 4, 'c4fe6825-379c-4a8b-9c38-5196db3a2e75', 4350.00, '2026-11-20T13:15:00.0000000', N'192.0.2.12');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (28, 4, '1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', 4400.00, '2026-11-20T13:20:00.0000000', N'192.0.2.13');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (29, 4, '9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', 4450.00, '2026-11-20T13:25:00.0000000', N'192.0.2.14');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (30, 4, 'adf4b635-7c98-48cf-adeb-99b6a776b7be', 4500.00, '2026-11-20T13:30:00.0000000', N'192.0.2.15');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (31, 4, '6f4718ee-6667-4472-8c62-a18f80f2623f', 4550.00, '2026-11-20T13:35:00.0000000', N'192.0.2.16');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (32, 4, 'b265c292-d677-42cc-8829-ac6e7cb43752', 4600.00, '2026-11-20T13:40:00.0000000', N'192.0.2.17');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (33, 5, '4822ae24-28c3-4cd6-8325-17e62b630ac1', 950.00, '2026-11-20T14:05:00.0000000', N'192.0.2.10');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (34, 5, 'fc0af236-d57c-4457-a30c-2492c6e392ce', 1000.00, '2026-11-20T14:10:00.0000000', N'192.0.2.11');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (35, 5, 'c4fe6825-379c-4a8b-9c38-5196db3a2e75', 1050.00, '2026-11-20T14:15:00.0000000', N'192.0.2.12');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (36, 5, '1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', 1100.00, '2026-11-20T14:20:00.0000000', N'192.0.2.13');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (37, 5, '9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', 1150.00, '2026-11-20T14:25:00.0000000', N'192.0.2.14');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (38, 5, 'adf4b635-7c98-48cf-adeb-99b6a776b7be', 1200.00, '2026-11-20T14:30:00.0000000', N'192.0.2.15');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (39, 5, '6f4718ee-6667-4472-8c62-a18f80f2623f', 1250.00, '2026-11-20T14:35:00.0000000', N'192.0.2.16');
INSERT INTO [Auctions].[Bid] ([ID], [AuctionId], [MemberId], [Amount], [BidDateTime], [DeviceIp]) VALUES (40, 5, 'b265c292-d677-42cc-8829-ac6e7cb43752', 1300.00, '2026-11-20T14:40:00.0000000', N'192.0.2.17');
SET IDENTITY_INSERT [Auctions].[Bid] OFF;
GO

INSERT INTO [Catalogue].[Category] ([Code], [ParentCategoryCode], [NameEn], [NameAr], [Commission]) VALUES (1, NULL, N'Electronics', N'إلكترونيات', 10.00);
INSERT INTO [Catalogue].[Category] ([Code], [ParentCategoryCode], [NameEn], [NameAr], [Commission]) VALUES (2, NULL, N'Furniture', N'أثاث', 8.00);
INSERT INTO [Catalogue].[Category] ([Code], [ParentCategoryCode], [NameEn], [NameAr], [Commission]) VALUES (3, NULL, N'Books', N'كتب', 5.00);
INSERT INTO [Catalogue].[Category] ([Code], [ParentCategoryCode], [NameEn], [NameAr], [Commission]) VALUES (4, NULL, N'Fashion', N'ملابس', 12.00);
INSERT INTO [Catalogue].[Category] ([Code], [ParentCategoryCode], [NameEn], [NameAr], [Commission]) VALUES (5, NULL, N'Sports', N'رياضة', 7.00);
GO

SET IDENTITY_INSERT [Catalogue].[Item] ON;
INSERT INTO [Catalogue].[Item] ([Code], [Title], [Description], [ConditionScore], [ListedAt], [SellerMemberId], [InspectorEmployeeId], [CategoryCode], [WarehouseId], [IsFeatured], [Specifications]) VALUES (2, N'Samsung 24-inch Monitor', N'Full HD monitor in excellent working condition.', 9, '2026-11-30T06:07:38.4550000', '3573a337-fee4-4da1-a2fc-01c5208b3378', 2, 1, 1, 0, N'{"Brand":"Samsung","SizeInches":24,"Resolution":"1920x1080","Color":"Black"}');
INSERT INTO [Catalogue].[Item] ([Code], [Title], [Description], [ConditionScore], [ListedAt], [SellerMemberId], [InspectorEmployeeId], [CategoryCode], [WarehouseId], [IsFeatured], [Specifications]) VALUES (3, N'Solid Wood Office Desk', N'Sturdy wooden desk with a wide work surface.', 8, '2026-11-30T06:07:38.4550000', 'fc0af236-d57c-4457-a30c-2492c6e392ce', 3, 2, 7, 0, N'{"Material":"Solid wood","Color":"Brown","WidthCm":120,"Drawers":3}');
INSERT INTO [Catalogue].[Item] ([Code], [Title], [Description], [ConditionScore], [ListedAt], [SellerMemberId], [InspectorEmployeeId], [CategoryCode], [WarehouseId], [IsFeatured], [Specifications]) VALUES (4, N'C# Programming Book', N'Programming book, clean pages and intact cover.', 10, '2026-11-30T06:07:38.4550000', '6f4718ee-6667-4472-8c62-a18f80f2623f', 4, 3, 8, 0, N'{"Author":"John Smith","Edition":5,"Language":"English","Pages":620}');
INSERT INTO [Catalogue].[Item] ([Code], [Title], [Description], [ConditionScore], [ListedAt], [SellerMemberId], [InspectorEmployeeId], [CategoryCode], [WarehouseId], [IsFeatured], [Specifications]) VALUES (5, N'Trek Mountain Bicycle', N'Aluminum-frame bicycle suitable for city and trail use.', 8, '2026-11-30T06:07:38.4550000', '4822ae24-28c3-4cd6-8325-17e62b630ac1', 5, 5, 9, 0, N'{"Brand":"Trek","GearCount":21,"Frame":"Aluminum","WheelSizeInches":27}');
INSERT INTO [Catalogue].[Item] ([Code], [Title], [Description], [ConditionScore], [ListedAt], [SellerMemberId], [InspectorEmployeeId], [CategoryCode], [WarehouseId], [IsFeatured], [Specifications]) VALUES (6, N'Leather Jacket', N'Black genuine-leather jacket in very good condition.', 7, '2026-11-30T06:07:38.4550000', '7c315fc0-670e-40b9-be31-960bd1875bbf', 1, 4, 10, 0, N'{"Material":"Genuine leather","Size":"L","Color":"Black","Closure":"Zipper"}');
SET IDENTITY_INSERT [Catalogue].[Item] OFF;
GO

INSERT INTO [Catalogue].[ItemPhoto] ([ItemCode], [Position], [URL], [IsMain]) VALUES (2, 1, N'https://example.com/bidnile/items/1/main.jpg', 1);
INSERT INTO [Catalogue].[ItemPhoto] ([ItemCode], [Position], [URL], [IsMain]) VALUES (3, 1, N'https://example.com/bidnile/items/2/main.jpg', 1);
INSERT INTO [Catalogue].[ItemPhoto] ([ItemCode], [Position], [URL], [IsMain]) VALUES (4, 1, N'https://example.com/bidnile/items/3/main.jpg', 1);
INSERT INTO [Catalogue].[ItemPhoto] ([ItemCode], [Position], [URL], [IsMain]) VALUES (5, 1, N'https://example.com/bidnile/items/4/main.jpg', 1);
INSERT INTO [Catalogue].[ItemPhoto] ([ItemCode], [Position], [URL], [IsMain]) VALUES (6, 1, N'https://example.com/bidnile/items/5/main.jpg', 1);
GO

INSERT INTO [Marketing].[AuctionMember] ([MemberId], [AuctionId], [FollowedAt]) VALUES ('3573a337-fee4-4da1-a2fc-01c5208b3378', 1, '2026-11-19T09:00:00.0000000');
INSERT INTO [Marketing].[AuctionMember] ([MemberId], [AuctionId], [FollowedAt]) VALUES ('4822ae24-28c3-4cd6-8325-17e62b630ac1', 2, '2026-11-20T09:00:00.0000000');
INSERT INTO [Marketing].[AuctionMember] ([MemberId], [AuctionId], [FollowedAt]) VALUES ('fc0af236-d57c-4457-a30c-2492c6e392ce', 3, '2026-11-21T09:00:00.0000000');
INSERT INTO [Marketing].[AuctionMember] ([MemberId], [AuctionId], [FollowedAt]) VALUES ('7c315fc0-670e-40b9-be31-960bd1875bbf', 5, '2026-11-23T09:00:00.0000000');
INSERT INTO [Marketing].[AuctionMember] ([MemberId], [AuctionId], [FollowedAt]) VALUES ('6f4718ee-6667-4472-8c62-a18f80f2623f', 4, '2026-11-22T09:00:00.0000000');
GO

SET IDENTITY_INSERT [Members].[City] ON;
INSERT INTO [Members].[City] ([ID], [Name], [CountryCode]) VALUES (4, N'Alexandria', N'EG');
INSERT INTO [Members].[City] ([ID], [Name], [CountryCode]) VALUES (1, N'Cairo', N'EG');
INSERT INTO [Members].[City] ([ID], [Name], [CountryCode]) VALUES (7, N'Dubai', N'AE');
INSERT INTO [Members].[City] ([ID], [Name], [CountryCode]) VALUES (5, N'Giza', N'EG');
INSERT INTO [Members].[City] ([ID], [Name], [CountryCode]) VALUES (6, N'Riyadh', N'SA');
SET IDENTITY_INSERT [Members].[City] OFF;
GO

INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('3573a337-fee4-4da1-a2fc-01c5208b3378', N'Ahmed Hassan', N'ahmed.hassan01@example.com', N'01000000001	', N'29805120000001	', '1998-05-12T00:00:00.0000000', '2026-11-29T17:59:47.3680000', 1, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('4822ae24-28c3-4cd6-8325-17e62b630ac1', N'Sara Mohamed', N'sara.mohamed04@example.com', N'01000000004', N'30011080000004', '2000-11-08T00:00:00.0000000', '2026-11-29T18:02:22.4190000', 6, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('fc0af236-d57c-4457-a30c-2492c6e392ce', N'Mona Ali', N'mona.ali02@example.com', N'01000000002	', N'29908230000002	', '1999-08-23T00:00:00.0000000', '2026-11-29T18:00:35.5830000', 4, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('c4fe6825-379c-4a8b-9c38-5196db3a2e75', N'Mostafa Nabil', N'mostafa.nabil09@example.com', N'01000000009	', N'29906190000009	', '1999-06-19T00:00:00.0000000', '2026-11-29T18:06:21.2740000', 6, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', N'Farah Mahmoud', N'farah.mahmoud10@example.com', N'01000000010	', N'30009250000010	', '2000-09-25T00:00:00.0000000', '2026-11-29T18:07:07.2270000', 7, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', N'Nour Ibrahim', N'nour.ibrahim06@example.com', N'01000000006	', N'30102140000006	', '2001-02-14T00:00:00.0000000', '2026-11-29T18:04:12.5560000', 1, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('7c315fc0-670e-40b9-be31-960bd1875bbf', N'Youssef Adel', N'youssef.adel05@example.com', N'01000000005', N'29607200000005', '1996-07-20T00:00:00.0000000', '2026-11-29T18:03:26.8790000', 7, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('adf4b635-7c98-48cf-adeb-99b6a776b7be', N'Karim Samir', N'karim.samir07@example.com', N'01000000007	', N'29512100000007	', '1995-12-10T00:00:00.0000000', '2026-11-29T18:04:50.1240000', 4, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('6f4718ee-6667-4472-8c62-a18f80f2623f', N'Omar Khaled', N'omar.khaled03@example.com', N'01000000003', N'29703150000003', '1997-03-15T00:00:00.0000000', '2026-11-29T18:01:30.1170000', 5, NULL, N'ar', NULL);
INSERT INTO [Members].[Member] ([ID], [FullName], [Email], [Mobile], [NationalIDOrPassport], [BirthDate], [RegisteredAt], [CityId], [InvitedByMemberId], [LanguageCode], [VerifiedAt]) VALUES ('b265c292-d677-42cc-8829-ac6e7cb43752', N'Salma Tarek', N'salma.tarek08@example.com', N'01000000008	', N'29804170000008	', '1998-04-17T00:00:00.0000000', '2026-11-29T18:05:42.8010000', 5, NULL, N'ar', NULL);
GO

INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('3573a337-fee4-4da1-a2fc-01c5208b3378', 5000.00, 500.00, N'EGP', '2026-11-29T18:15:01.9660000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('4822ae24-28c3-4cd6-8325-17e62b630ac1', 4200.00, 200.00, N'EGP', '2026-11-29T18:15:48.1310000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('fc0af236-d57c-4457-a30c-2492c6e392ce', 3500.00, 0.00, N'EGP', '2026-11-29T18:15:17.6330000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('c4fe6825-379c-4a8b-9c38-5196db3a2e75', 5500.00, 700.00, N'EGP', '2026-11-29T18:16:39.0300000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('1fa2ef59-e4ec-4d43-bb2e-6c32d4ff2278', 4000.00, 100.00, N'EGP', '2026-11-29T18:16:46.2960000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('9a1b9fbb-cd84-42ca-9b09-7f582ed27db6', 6000.00, 1500.00, N'EGP', '2026-11-29T18:16:12.5950000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('7c315fc0-670e-40b9-be31-960bd1875bbf', 2500.00, 0.00, N'EGP', '2026-11-29T18:16:01.2450000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('adf4b635-7c98-48cf-adeb-99b6a776b7be', 8000.00, 500.00, N'EGP', '2026-11-29T18:16:21.1890000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('6f4718ee-6667-4472-8c62-a18f80f2623f', 7000.00, 1000.00, N'EGP', '2026-11-29T18:15:30.5380000');
INSERT INTO [Members].[Wallet] ([MemberId], [Balance], [AmountOnHold], [Currency], [LastUpdatedAt]) VALUES ('b265c292-d677-42cc-8829-ac6e7cb43752', 3000.00, 0.00, N'EGP', '2026-11-29T18:16:23.0220000');
GO

SET IDENTITY_INSERT [Warehouses].[Employee] ON;
INSERT INTO [Warehouses].[Employee] ([ID], [MemberId], [WarehouseId]) VALUES (1, '3573a337-fee4-4da1-a2fc-01c5208b3378', 1);
INSERT INTO [Warehouses].[Employee] ([ID], [MemberId], [WarehouseId]) VALUES (2, 'fc0af236-d57c-4457-a30c-2492c6e392ce', 7);
INSERT INTO [Warehouses].[Employee] ([ID], [MemberId], [WarehouseId]) VALUES (3, '7c315fc0-670e-40b9-be31-960bd1875bbf', 8);
INSERT INTO [Warehouses].[Employee] ([ID], [MemberId], [WarehouseId]) VALUES (4, '4822ae24-28c3-4cd6-8325-17e62b630ac1', 9);
INSERT INTO [Warehouses].[Employee] ([ID], [MemberId], [WarehouseId]) VALUES (5, 'c4fe6825-379c-4a8b-9c38-5196db3a2e75', 10);
SET IDENTITY_INSERT [Warehouses].[Employee] OFF;
GO

SET IDENTITY_INSERT [Warehouses].[Warehouse] ON;
INSERT INTO [Warehouses].[Warehouse] ([ID], [Name], [MaxItems], [Latitude], [Longitude], [CityId], [ManagerId], [ManagementStartDate]) VALUES (1, N'Cairo Central', 12000, 30.0444196, 31.2357116, 1, 1, '2025-01-10T00:00:00.0000000');
INSERT INTO [Warehouses].[Warehouse] ([ID], [Name], [MaxItems], [Latitude], [Longitude], [CityId], [ManagerId], [ManagementStartDate]) VALUES (7, N'Alexandria Depot', 9000, 31.2001, 29.9187, 4, 2, '2025-02-15T00:00:00.0000000');
INSERT INTO [Warehouses].[Warehouse] ([ID], [Name], [MaxItems], [Latitude], [Longitude], [CityId], [ManagerId], [ManagementStartDate]) VALUES (8, N'Giza Hub', 8000, 30.0131, 31.2089, 5, 3, '2025-03-20T00:00:00.0000000');
INSERT INTO [Warehouses].[Warehouse] ([ID], [Name], [MaxItems], [Latitude], [Longitude], [CityId], [ManagerId], [ManagementStartDate]) VALUES (9, N'Riyadh Depot', 15000, 24.7136, 46.6753, 6, 4, '2025-04-05T00:00:00.0000000');
INSERT INTO [Warehouses].[Warehouse] ([ID], [Name], [MaxItems], [Latitude], [Longitude], [CityId], [ManagerId], [ManagementStartDate]) VALUES (10, N'Dubai Hub', 20000, 25.2048, 55.2708, 7, 5, '2025-05-12T00:00:00.0000000');
SET IDENTITY_INSERT [Warehouses].[Warehouse] OFF;
GO

ALTER TABLE [Auctions].[Auction] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Auctions].[Bid] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Catalogue].[Category] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Catalogue].[Item] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Catalogue].[ItemPhoto] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Marketing].[AuctionMember] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Members].[City] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Members].[Member] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Members].[Wallet] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Warehouses].[Employee] WITH CHECK CHECK CONSTRAINT ALL;
ALTER TABLE [Warehouses].[Warehouse] WITH CHECK CHECK CONSTRAINT ALL;
GO
