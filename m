Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213274;
	b=HCQI6prr0cLnrojztiZUuEuYsi2UJy1z/gkgJWJofCFhnG8giFlnDlmNw71IlrThIrTk
	 EwC2dk+terJMUCPw9oxFnC48tYbBLJ5QQzozNIcxpJzMvP/5/3aH1+snSXSa8PbCjbbgr
	 nfao7fTdU8WXCcq99vim3nprmn2AVLbGaqt6Btdkb8RbTdNImUF4tyMaotcNlThSfxKsQ
	 MB+OvgCv3PWBeaZ17froaVqT4E26dNAIDnD+LM3qbczVjSniOtgjeKncHalT7BrFVumft
	 n0GKlXKDY8VcVtYCYayOH61M9Z4iOWI9cXOKkGpF7OI4mfhxNeyLqpKhsyYLD/PzgRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213274;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FO/GjVXjMPuPYf6Y6QkaqHzfy4yuLn4aKhQmACczh6s=;
	b=H/dNoqBD5aAPbSao8Mpq0jUUHNjAGzqE6/tV/JDbpfWnxR2+DWoXuGD9AxiWa1Gm1GPC
	 rlLnVvVK0Zshdv6uqSpMCMEeQODeCQhCo97nNtime+IuAj80QLSSGtxiuQHWMOmiP1Ssm
	 gCywC2cA29Q5KgOyKVZgD8o2f4+FWWabkxbLV3rQ3lip8VSvcn4v0Sf323pNzyc/uhJfQ
	 gXPjMtnXCmG5KjgDqMGfLl4nJgMskeBcU6+e/KA2fVqLBGk0x8UsxSkcrBkNMIwY3zsfp
	 /OZ++g/F0BWldHjOQ3uJVNhpyE03GNPPoOaajCfBZ6Xz6+5L/vD4myQQjq6KGJlDdbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FScGRzKW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011039.outbound.protection.outlook.com [52.101.52.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D71A606A331
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 12:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D71A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FScGRzKW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VwHF8DMle/x7AbrKyWVM1/OUNgx/ucgTUbJyiUyH338+2b2gyqXaqWH0a+pIjFf1G6gH614QW/QoP1IGQ1Ar2CGPk2KgKN0STDF+2obqw7vFf6j8HClLxvY57LrHFof4v+9OKtA7ZMaBhTtdHnX50ehWivN4dyj2mgRxmFbC7ECFzNjynBCobZxPOXSwLgxxwWni7qhsfXEoe1+CnV1L5KMKx3gcZQJnDHG9pHyWIsmmRDgKLZXH4pIbrtZYOYRmgwlE97BdqED0qi6P2OZa3KB8Ix6VNv7wmXHA2zVMRfqNw+W/lUYXYZAHYVFtGC6ZN6eoQtzShZM0bLMSXm0RjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FO/GjVXjMPuPYf6Y6QkaqHzfy4yuLn4aKhQmACczh6s=;
 b=UacnceUABHUORkyeCWDy4rKgaooJYb2FgB93j68fi5m+E1rWYVRootkgnL3JDkRmimta4P5d3Nk7WWvHyNHvcrY5LYGusJg6YXJA6n5fYAabHuI6+noAHxecSvTeH77pE+0OijYk4ZCQ5hF6tczsN2D44HJo5kv+RRlVIHlBoQQRorejtPfnBXDWM2IKwuk+GC/Pgo9nfqDY1W5RJQC6ai43TZ3qcqpMonbA0K9qeMec86Kx6NTFgCyaS4BqY+KFNjhs37fkFQIQYP2HVM1xWPNCXV3uS3Bo8X/3b/IXq1t+5ruewZ1e7J0IsB/8IpvZ1Q4Dr4fNfDwcU3MNIQ46Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FO/GjVXjMPuPYf6Y6QkaqHzfy4yuLn4aKhQmACczh6s=;
 b=FScGRzKWD7YOUTO/WozqzoD3kNUCugBJpY1ZkZXgjkH3CSTfyryDDTVUMJ83JY545H9fWFJOYLrbov0Z4Dk3pAly3RhASrvUcGiSEvpLhNVA4RU66TYXTXbbvcLxiK5b9m3yLkwnsydmtfXntM1V0XBo9BaCpubIKq2L78NaMjY7EQJdaBDClKwAXVTH1tQvottSBCq76jwCz3sh1+w0V9qWRTdslrglVjQ4VIZzSWPMcst4VpJCVJZMWmY+gko7jCcTWTkaESwsvI/KfKiceH8ktvsJGjUZvBEiC9ecz3SoOSrNMHGbqVy1BKPgcpFkW0f43U1WEzn74g4bCJp4CA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:47 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:47 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:36 +0900
Subject: [PATCH v2 4/7] gpu: nova-core: falcon: select the BAR2 engine ID
 for DMA transfers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-4-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP286CA0028.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f24e01e-031b-4921-b202-08df506ce07c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	NRZ0aPKtVXY+ktpprTu5oNK0fhTRH7u8DKddQHgcmKSfeSk43wkdDtTfQg/3Vg6Pto9Xrqv65tRLgC8DVBygXeHsYGfHQpUFIC7SxXt8PcYlulYU4iIOPxsx51kYDuermXRDlt1/9A7vhXRlZrB+TlbDfjIbYUsYZn/aMbGTltl+WNvynzYeof3g7SqI8jF8Lw5v2DM61fSrWu2rCT+XOzmrBDsJ500S6epdG9z/cnQqS6fHiCRu9VUMn5Illb+d9Zap1wNGEE8RV5ums8ZflZnpQemym1CRmWN6eFOsxQ1H+gB66u8eYGJmb2Xc9BOoF7hea6vaWQAwS4Xr8F77PGvFzaS/5FpozeiEXGTeENtLlFTMkl9GFhlDbVJTFaq27vkD6a2TW64YsOpzuJr5BJgW30JYkOymbVttZ9iMlFyKwa2gDZ0cU/h9ioW9SnbUFvbCCytZoJpXyWyFCH/gWkxQErbgfAsiza4zTVW8efxEhd7DX5ME7WlI/ysHnuH8zjtlE9M8prqd6z0NNLGETeKZE40QtcRdcR1JylueSF+vWUb8sSUgunoTETW+zajRUZloA7twZypegN5BgfTyHOw8R0Gk/42Y6Xdh6kbNUtp0f2sgphR/1T5HTlVNVytmc5xi+gkR10IRO+6uyf4pIAE7MCzARo3rTruDpn/qgqw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?akVVdjFQVGozeGRFR0lxczRILzBtenplUVpNWDlFODE1V0s3MUxBT2Q4amxL?=
 =?utf-8?B?RTllLzJJQlFnbDZBZUNYb2tTZjFMRmhLUUd0dzVYZ3FKTkppOHF5ZmFxeGVI?=
 =?utf-8?B?VXlaZ0tEWFBnOUJVZVpTRmFTakVmZXNHZy85UlBScWpFVGxjQTZWa3JqMk5s?=
 =?utf-8?B?Ly83akxBWm5kb1A4WW0yV0ppbk0yWk55MnZidG1McWVXRHBneFA0c3BtdXpu?=
 =?utf-8?B?TElQN0RPRlBxQW9jZWpsTkRDa2MwODRBa3RDMkgyNU9yblhxaEtJd01nQ3pu?=
 =?utf-8?B?MnNJU2dQR3BTLzNIMXFHZzVPbmFwcUoxRjdxQkVuaE52cmQxSWluSzhiSDdx?=
 =?utf-8?B?Smo2V3dlQThGeGg5WWkvbHN1NWlNeURwL0NJWWF5WUtHQ2JhQzI0N3FPWjE0?=
 =?utf-8?B?TkVGVzlNeGk4MVJNMXExUGpMaFZYUjZxZlVrQ0xoTkkrcy9XTnN4d2NsSThw?=
 =?utf-8?B?aDlQamVnSDN2VndKMkN2L0ZHbWw5QXNVTC91US9xc0pPUTJDcWRtWVZZL2JB?=
 =?utf-8?B?NzRmcEJsSmhSVHJPZzdKcDRQbHNoWWcyM3ArUzBSV3pXcTdtVGU4OTk1bDRo?=
 =?utf-8?B?MVl4d1FxNFZhSkJ4YzBIcEg2YkJoMEsvbmlHSXVqMEZNM2ZoY2huTXNyNWpF?=
 =?utf-8?B?clN6ZUJmQkdSZnBCVldBVTNqS3BTR2dqN1BxMi9IaGJzcW52Sm85SUtIRWM1?=
 =?utf-8?B?RUQ1eDlmQzQ1aDZ0ZVdMNUVQbE1ITUYwUVJua0c2UVc5TGdjdVpDQlU2Z0l6?=
 =?utf-8?B?aHQ0bHdyTEZ3ejhLWkpNNldKZFhiU0U1czZYU2FoVmlnZVRyQ2dvNi9oQldO?=
 =?utf-8?B?NXlmcnFhdU93MkUydnRXbHFiNlR4L0ZGWmtlSXVJU29EenA3TXZNN2RvcHY0?=
 =?utf-8?B?QUpZMXh2cDkvcjhkL3Z0TEUySXdKU2g5a3RkZnlwQWlJdCt5a1BLRjI0cVh6?=
 =?utf-8?B?dlp6YTY4SUxhMzlVUHZ3UndvN3VCMURzQzE0OTZ3eG1HckkvZ2Y1VlVOWlRp?=
 =?utf-8?B?VXRDZGc0bXAwbkIyUEVZYUhJSTdYNkNYZnNFK3BwOUY1R0ZVVGpsdjI0M1Uw?=
 =?utf-8?B?clZPNXdvcnNuNVdwcjg5ZVJsTjdPYjdHVExPYXQ2QXRSeWFLYjEvcUxqMG9G?=
 =?utf-8?B?OUt1WVE3aDdLZW1PSzdvdEE4b1BRL3dFdiswUk9MWFFUbFNLK2tNYmY5dWtH?=
 =?utf-8?B?Wmd4SUdDdzduVUl3a2lRUFZRN3IzRkhIeDIrdDNnK0NDRytPNFdGMklTTkUz?=
 =?utf-8?B?Njd2TEtINEM3Zi9UYlVSd2FHdmdrT1RMVVFMOHNIK0h0cmtBNjYxRzJUZEl6?=
 =?utf-8?B?RG9sYko1UGRLRi80bXllOXliMmJ5Z0RNOGhiSis1eDVWd3grb09XanY3RUJR?=
 =?utf-8?B?UURxcE4zNGJWdFB2enp0MHRlU1BYSFE4QnNvMHZpREZCVzdUdzYrcmRqMTRl?=
 =?utf-8?B?OE9meWhzSjVlU0N6OHNaYmxNUlN0R1BGYjFmK2dHNHV1dlg3TzByWXlXanlt?=
 =?utf-8?B?eGFhdWc3bGhMMWdUTFdSdWQ4a3cyNlowMFUzTllLUTdRaTFERkdnY2hDQVpr?=
 =?utf-8?B?ZjlYZ3o2aWdNcHVLVmtET1VCaTczZm41ZXJRRmo4YXlNMnV4T1JQK2IxMWtF?=
 =?utf-8?B?WnQrTkJRNGVnbGFEMWJiaStaNnlOSXNSdFBudENidDdQOHRNb0MyeFYwZlUy?=
 =?utf-8?B?dVFQTHRKR0pKSEFaUm4xUEEwVWUzb3NydkgyQUR2VVBVcmgxQisxS0ZRdUFS?=
 =?utf-8?B?THVIemM5RFRhTEd3SWJTVEJDa3hNRFNVbkNGQkYwV05OM00xbjhieC8xSlMv?=
 =?utf-8?B?bzV1dnlIai9KKzVEbFEyZ2F6eUllZ0pNVUl5OVVVU0NlQjlpaFlCdWlVK05w?=
 =?utf-8?B?Z0R4aXB3Vjk1TWN4Z2RjbzlFZFc2UE91S1ZHdW5udnd6VFRkNHNTWWVhdFE2?=
 =?utf-8?B?YXdiY2pqOW5wRTRzY3kwbmZzNjg3Qi9BcERub2Q3Nkg2YTdZQUphQUZpOCsv?=
 =?utf-8?B?RzBVVWh6QXRDUHN0R3d1NWxFaHk0OFdoaUpVVzc4ZHBubmo5czNoNzVCTmpX?=
 =?utf-8?B?MVZyQ2tMTG0xNUpySndxelZCanlQUW9wd3JMcFVBMGxTb0VoQUJTOEhBYnQ3?=
 =?utf-8?B?dndHVm8wc21iUDd1bHdwdS9Cd1lKSEV1dTIzSEhTa3Z6Vy9uc0tGNjQwMFFT?=
 =?utf-8?B?Tk5NNGRQZmlPQ3V6RW1Qc09YbjFtNW9LT1dabXlDR0l2YWZxTXd4WWVlQ3hW?=
 =?utf-8?B?M1dDT05oMWtNUFpmQmZxR2RxVXdsYnBDWTFFcTB6N2xTM2IvZ2VaSE85MHRN?=
 =?utf-8?B?K0VQZnlrVmtXVVdlZ1lKMU1OamN3T0FEcXBmN3NZTDhRUmF0cCsvYWZnQ2Vs?=
 =?utf-8?Q?LdqeTkn8PV7WzgTcR2mSP3WSrZK7oGS1NLjFePti2xcpX?=
X-MS-Exchange-AntiSpam-MessageData-1: Wbgn4YTk4S7Uvg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f24e01e-031b-4921-b202-08df506ce07c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:47.4948
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: avcPu2S2PQg2vYwRcEfd5kB+HOR3fY6A06+aJM1vZ5+Fw/EDyvdF/yCOBS+hUq5XrL3Aq4qBCgFxCCs0rEpkRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460

From: John Hubbard <jhubbard@nvidia.com>

When Open RM loads a binary from the framebuffer into a falcon by DMA,
it selects BAR2 as the MMU engine ID of the transfer, in the falcon's
FBIF_TRANSCFG register. Nova-core's definition of the register has no
field for the engine ID, so the DMA transfer code has no way to select
one.

Add the field, and select the BAR2 engine ID for every DMA transfer.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: select `Bar2Fn0` for every DMA transfer, as the enum doc says]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs | 14 ++++++++++++++
 drivers/gpu/nova-core/regs.rs   |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 0a375394f71a..bd0885be3ffe 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -160,6 +160,19 @@ pub(crate) enum FalconFbifMemType with From<Bounded<u32, 1>> {
     }
 }
 
+bounded_enum! {
+    /// MMU engine ID under which the falcon's FBIF issues a DMA transfer.
+    ///
+    /// A kernel driver should select `Bar2Fn0`. (Only GPU firmware selects `Own`.)
+    #[derive(Debug, Copy, Clone)]
+    pub(crate) enum FalconFbifEngineIdFlag with From<Bounded<u32, 1>> {
+        /// The engine ID of PCI function 0's BAR2.
+        Bar2Fn0 = 0,
+        /// The falcon's own engine ID.
+        Own = 1,
+    }
+}
+
 const PFALCON_REGION_SIZE: usize = SZ_4K;
 const PFALCON2_REGION_SIZE: usize = SZ_4K;
 
@@ -482,6 +495,7 @@ fn dma_wr(
             .update(regs::NV_PFALCON_FBIF_TRANSCFG::at(0), |v| {
                 v.with_target(fbif_target)
                     .with_mem_type(FalconFbifMemType::Physical)
+                    .with_engine_id_flag(FalconFbifEngineIdFlag::Bar2Fn0)
             });
 
         for pos in (0..num_transfers).map(|i| i * DMA_LEN) {
diff --git a/drivers/gpu/nova-core/regs.rs b/drivers/gpu/nova-core/regs.rs
index dfe7944cf1e7..050054a2b23d 100644
--- a/drivers/gpu/nova-core/regs.rs
+++ b/drivers/gpu/nova-core/regs.rs
@@ -18,6 +18,7 @@
         DmaTrfCmdSize,
         FalconCoreRev,
         FalconCoreRevSubversion,
+        FalconFbifEngineIdFlag,
         FalconFbifMemType,
         FalconFbifTarget,
         FalconMem,
@@ -291,6 +292,7 @@ pub(crate) fn usable_fb_size(self) -> u64 {
     }
 
     pub(crate) NV_PFALCON_FBIF_TRANSCFG(u32)[8] @ 0x00000600 {
+        16:16   engine_id_flag => FalconFbifEngineIdFlag;
         2:2     mem_type => FalconFbifMemType;
         1:0     target ?=> FalconFbifTarget;
     }

-- 
2.56.1

