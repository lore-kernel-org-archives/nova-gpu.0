Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796028208;
	b=MnJuJz3c3V54f9Ok4D/boGlry2mSrCuUXmxYTrLlN5I1QlbkJ4+5WynZ9OHyixd5UFaR
	 7gOLhTAgp0R9vTQWlF5p11/GKEqnoSgpHK9oxCEI/VmqWAk+fPmgw7VRvVO+svRZ6h5n4
	 soi3ZVxhJTnEmbKIlKOehv9XAp7X6cMIaYaXzCNerNZvuzX7S7B6BbmqLacaKS8xqsrKj
	 8pCnX0TOQsdCs7X2/2Dc30x8mY7O2LX0lrK9lIe6Vu0tuxvy6FAl8FCDtSGAnspCWB1AD
	 0312bxzpfNjYVuyVr1krbXpcBDTfoNJaeUPoKE+5uyEzLRz6gwYUd3e7sRG6V+Qnkaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028208;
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
	bh=5i2IQYjx24n4xJX4ZqVxXTPOabduN6TaXZVC07Kfj1M=;
	b=ET7MGFiZeObCz/4V6hZkpQbxCo0npb84qqAu5hjzep6Do14HD2Gs0YdOB9bsIbrOHeiy
	 dYRc4INOS6N/GUZxaTQUXi3+3kvbhLq08jYBkcIplkbm3DFXmqFm8BGdaW/BMQB9m3tL6
	 TR/1/INffiJv4o2t19WhYCdqjLqmPExP9tSeA6c7AlrPIqVU1Tkjwpcx+vnZOOmsK4o66
	 0UCzxRIutSqK5lO3MuADX0NBVOOggUYr8GbTIO/uEady8xuW6DkSuaHzDjiDfP6ln239N
	 MYEyCOWgJ9xSVJNYrp627Mm3q6FKjbzgC8+a8bxiZG27RNkDRmQNWmC/9rVQuwzPDQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b4Rl9XO4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.8
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010008.outbound.protection.outlook.com [40.93.198.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C538606A698
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 08:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C538606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b4Rl9XO4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FnGExABduhd3w7KNlDRnabyMGfi4DwPibnTlIl5EpMA4ClD3/2VousPUOJAKShOehAqrnNQjY+vfNR6YEDEOXe2yFi1bgvYB3iSQbLf8hzKBwCN1oVC1b1Mlqkh42vWn3DsRSUW2FPu9WWV/hYW9lGq1lwVmIjIrl07X1rnmaXWK+bY52tEF2rI8au0EFKlOrq7ah0mr3Dmy4tJDlU0VBB75hYKQJ4tMATr5LnvuK42P/7h5osxwRNow1XDzgP0In0UVWSKd9NzvWr1RKH+3I15qhC1u9EQTP0kr8/6fvwkBFpb81YX6sG1VPgzzqlHECqafaW9HNlSiuLeSGyrRPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5i2IQYjx24n4xJX4ZqVxXTPOabduN6TaXZVC07Kfj1M=;
 b=g2rkbeSCCzcU8BvUhG+/3CNNKuXCMrDvChyH1d1ehW6nD137jUYlZG+tv9WVdeLKg458Ai0Tn6a7BvlVFqBDB7operzSpk0OHg7Y8G5cR8el2PpHnwIBxhao1y+LbUW6+5b5TMK2vppRuKnQeFLxpVmDYFL6swvfxKrFz4GlCILRBoowgJFEcK9EDrDT2CDm+NX9nZVfP3k032YLca0X7Q3zvi+a/PzGtYtzEr3rJXV2LhptbkS6QlcRTfJatEi9yRAF4MOnldTR8q11GbQejRhHINhep25nOM9j2UHl0CWCFn7knMZYPlu8LYyLRImVOeXvDo6CcuJeZfjupjp5Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5i2IQYjx24n4xJX4ZqVxXTPOabduN6TaXZVC07Kfj1M=;
 b=b4Rl9XO4bQFYtr+nRTPh58oHe2houHUTcjMakOXFCH4F+NciM8HGFAhPyjbqoVLlIgYVF37WFCHorRgc84SeFwdRlyk395yKTpQLqUm0pw1tFeiIHm7v+q4pr4ZmgJqzoJbVlwd+0Gk4o7fjAbOoSo9WsIf37KIR0aO20W32TQBoRFdRqVB649j0H6EEy5n4eMnoAy5ALC4L/1ZhT9Yrf9NrpE1q9nIVbAu8MaI+HclH1y1ypRFOnpXfMCleS7CvKJnlW7HvwhmkgVbYZocDzx9F6/ofTYOsc1F8J1cMlPaV8Kk/f1ISCC3LO2JjGR29Z5HHHg4b8A6R2ZuA9ctzpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:43:03 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:43:02 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:36 +0900
Subject: [PATCH v3 10/11] gpu: nova-core: gsp: take all the msgq layout
 values from Cmdq in MsgqTxHeader::new()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-10-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYWPR01CA0050.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 54243058-7091-4fa3-ec7a-08df4ebdf1db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	FV7JKN0DzFVsgNopvfXeNFqtHf0HQN19WZFnEvDE87VZ4XdITkiYSGUT8FNz+vGAAOnHfkhQtHOzsJJR9aPsQhdgTciw2smA9iCQJlgr8BySYodlABfgJ0BluARGUIFx63w7wu7IzHmasgkSPyLr8Nu8e6B22qgnbnsysfm9wZlnzf/ChW8t0IxoVEZPWC+DUFp5L8IuPsbkOYuhC8egFMzDQyJCg0T3ktHQXioXlK94Vr+dRml7W8Tg1+ZP9Km2goFZsIeIX8fpmDIMh88+sMdu7wN94XBCvD4b3TkF+Lii9r64nDICJcSNw54op5HkcmaLXBM8CEooUZQSFKVveE0xkPYbd1GFb8+wUQht7H2a3bBUIhATRAhhUyIVA5UYLzE88TbcC/qKbtWLfH2OV7BpMORotniefmzyDv4TWCBjMjfieBFRIc1Ug/mYZUsJKSWjnAsbwij2PCNkOQX2H1f6Q4Ij6HYROQoCrBaHF2FgML4magSF1mvm/dIM5F38gtfKThuEQYThvPLYFQSK7yrm6kk62m0PNyjVGE1SNVpnFLE5tk3v9UJF+uiR/FmQ5GGvF3WZs1ijapltOvfiIFy7OS3FutyQcbd8flRJe8454544M6Bap2k3DWiYWu4mQfAmGKLo8Zaf4ObMuXkcwb0rsnd32ms34zh/IpzPNiM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTErbjlXWUtqSjBsc1dGaE5FSnd3QmsvZ3R2NHo3eHZHaUd1L3JHVXpwMUNP?=
 =?utf-8?B?cGxhVVl3dGdCM3dIbjdtczI3QmtwZ2xUakhxc0RpSzFCM1phV0h5RUw2Umo5?=
 =?utf-8?B?TUtjYnU0VzJLTzNRNFZFcFhvdTBYb0ZCVnF6bWN5U3FnUmxCcXdXZzQzMmVI?=
 =?utf-8?B?a1lzUk5YcFVYVVVnZkt3bGQ1QlNEVnlqYXZvZU81aUJ4UzFkck9HU0w4TTI1?=
 =?utf-8?B?S2xiZ0VFRHdLQnpnV29mbUhIWld0aGJQa0N4MXIzQm1TanlVZW5UR2o0ek5z?=
 =?utf-8?B?SzFpREdZYkZTMTlrZ0NQMVdOZHlqbmluclFxenlydUc5aWc2eTVwQ3JjNEZW?=
 =?utf-8?B?V2syV3Z1NmNnR1pCcFFnZ25sbHFoRVpKRUMyYzRTNHRVK1dBdWFPbEZYZjNQ?=
 =?utf-8?B?SEU5emZydEhZT2NRT3F3R0Vka3RHdG01YUdrUVk2ZzJ3cUxzakdneXB0TnUz?=
 =?utf-8?B?N05YMW54Mi8zaUhXU3ZHMHhpemhYRk5vc3V1K2ZpZVlMUjA5WTh4QXRQQzdR?=
 =?utf-8?B?aEgxRnpyb0xpcVRpeStOaDVyK1JkZzNVM3hJL2VOVTZ0bzByQm1Zb1JCQUJQ?=
 =?utf-8?B?aFRpYWZ5c0EzZ1R3TVUySkpEZmxGOFFNZi9GL0JnTEIxOFkvbEFqSGpZWkRj?=
 =?utf-8?B?c2w2OWg4N3d6NTgva2hUeCtpdndtd2N6bmE1ZWIxVXpKUlNxODJRelVmQ2RB?=
 =?utf-8?B?NlNPTnZHNGxyLzl2Z3Z0cHkyOWc3YVd5QUJKeFNXYXVObFpaMFd5em8wWjVO?=
 =?utf-8?B?Yy9BWm5lTWpkUVJqdWZWL3ZPYmV2amY0NGQwbjU4Mjd1NDVQVmFqcjl4cUNZ?=
 =?utf-8?B?ZkJHc2tNZVBpbkZhYWRES09oUld5dnVZQmtVV0I0SGJXODlPYzEwYUJKYXh5?=
 =?utf-8?B?MWMzZlFINnJGN2tzM1N1aGxqcDQrNUI3L09IMXJrY2IrR25BQkV6RStuakt4?=
 =?utf-8?B?cmJScGlwaWVEb0FkWllQR2RPOWw1Y1RMYzZveVR3a2ZPY2FEamU1WWNrU3g2?=
 =?utf-8?B?OUw4dW9zb2hHMUlrSnRRQzBzejVFcjZVdmZyV0g2S3I5Y1VzTDFFN0tGdzFq?=
 =?utf-8?B?TzRBRzVhUjE5b2UvRzA3ck9DOFg0R1JQc2lvTWlVNURsRmFXeVFGVTNveVB1?=
 =?utf-8?B?RUcxMXk4a0VFSUdtK1lha0praDMzaTNDV2tBOEk4WksrL0VYbXdlSWFqZE1j?=
 =?utf-8?B?Q0tMU0xGeG83NEx6NEhEazFFMDlPM3dOVWs4ZTlqdEVBKzI4WEhiS243NXMw?=
 =?utf-8?B?eW5sWWx1OWpiNExLblpzMHM2Vk1JaVVXY2thck10cXJJNGJSaWVnSDVhZ3dH?=
 =?utf-8?B?MnlISi9nVlFNTzA4T1JQdWNueXBlWEpJaXhsN05zOFRibUtsN2phZ3dOcnV5?=
 =?utf-8?B?UWxmbXlNOGNFTHlQbi9RL0NtTFNTMGlYalp6bXpPOFhFcnQyeHpJT2JzdmhI?=
 =?utf-8?B?elo4WUhKZDFFRVQ0VGxxbElSaHhhU3pBVkthcnA1djhSU3RJcFFjS0JaZlNP?=
 =?utf-8?B?T05BZGlkeXRhZzhrWnNOcGVtNFlxS1h6bVJBaVJvWFJYRXBNVWxseXA5dHpu?=
 =?utf-8?B?L3p2R1BxZUVyWExGNmpDNE05eVQzL094SzRaODRtZDFaQ25ualEzMU5peS9i?=
 =?utf-8?B?SDA1Z3VicjBlMzlYZURZSXUvaUFPaUZ1MWRUOElvQ1NzSG84WUEramNPOHVm?=
 =?utf-8?B?dEVhT0JYaks3Mk5yRjlvRXRQTWxZeEFtWklCU3haRTBsR0t5ZHpOTm9WK29q?=
 =?utf-8?B?SDQ3Uk5wVHh0akdzVXpwcmtKVjF1TjJQWnNKSFhUMTlhb0UyQmVTMCtKc2ZF?=
 =?utf-8?B?cVd5eTJjVHNkN1FTa1c0T0gyeVdneEY2Q3JOam5LOGVOQVcwS1loalpxdVp5?=
 =?utf-8?B?MG5HakdJWDRrM2RIUXE3UW1YTVRZV1oxNEEwTFBQbEhUS1R4aDgwVGNnaUVQ?=
 =?utf-8?B?U3lxUXQxbHd5RDl4UXFFbUpkV2ZFRDkzWGdhK0FZZGJNWkxqcGdmb21kTldD?=
 =?utf-8?B?Zkg5aENpN1V5Q1dMUnFrMG5RTHVGbXNoMjMzTGZabHN6c0NyUElyaDhXTHBx?=
 =?utf-8?B?bGtGZHNUM3VURzdpejEwVUVOd2ZCT0duejlqUGZuQ01GSHZIL2d4NTFJODR6?=
 =?utf-8?B?bjV5cHd3WDRLWHU2ZEtTdlJtQ2FyQWVsQVEvMk84SUJWWEIycFFvcUhGUTlD?=
 =?utf-8?B?Sm9BSXl6YS9GZVdKSTFDTXNTWkJtVVpkRVBvYVU4ZjRSWVY3Y0x3UWgwWFZ2?=
 =?utf-8?B?ak5KcGZtZmdwK2xXRktqc1p4a2xOZjhuZEt6ZisvTGd5QTE3cFpGcXV5Mksr?=
 =?utf-8?B?VDlvWHM3am14blRsU0V0T2hHZ1NmTnAwWTd3NWtWQnB2SkFSRUFybDhpUVFC?=
 =?utf-8?Q?bgq+c/yH416DF6CA7qg7+whutZGZXzNFaSR2Yycu3uyz1?=
X-MS-Exchange-AntiSpam-MessageData-1: ynoD34N7Llk/dg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54243058-7091-4fa3-ec7a-08df4ebdf1db
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:43:02.4493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bjuN1ysm2mj6t0F5QKgVBgpu+OtuZIzKvfhGB0GxOQSM/g4oNqSWwPjD3kM7UGNgxennccHuKr+kF8ZoPrpw2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821

The queue size, RX header offset and slot count are layout constants
just like the entry offset, so stop passing them as parameters.

No functional change.

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 13 +++++++------
 drivers/gpu/nova-core/gsp/fw.rs   | 23 +++++++++--------------
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 54b5d94d1328..10f6ddcf3eb5 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -7,8 +7,6 @@
 pub(super) mod gmc;
 pub(super) mod rpc;
 
-use core::mem;
-
 use kernel::{
     device,
     dma::{
@@ -176,11 +174,8 @@ struct DmaGspMem<'a> {
 impl<'a> DmaGspMem<'a> {
     /// Allocate a new instance and map it for `dev`.
     fn new(dev: &'a device::Device<device::Bound>, bar: Bar0<'a>) -> Result<Self> {
-        const MSGQ_SIZE: u32 = cv!(size_of::<Msgq>());
-        const RX_HDR_OFF: u32 = cv!(mem::offset_of!(Msgq, rx));
-
         let mut gsp_mem = CoherentBox::<'_, GspMem>::zeroed(dev, GFP_KERNEL)?;
-        gsp_mem.cpuq.tx = MsgqTxHeader::new(MSGQ_SIZE, RX_HDR_OFF, MSGQ_NUM_PAGES);
+        gsp_mem.cpuq.tx = MsgqTxHeader::new();
         gsp_mem.cpuq.rx = MsgqRxHeader::new();
 
         let gsp_mem: Coherent<'_, _> = gsp_mem.into();
@@ -476,6 +471,12 @@ impl<'cmdq> Cmdq<'cmdq> {
     /// Size of a queue slot. An element spans one or more slots.
     pub(super) const MSG_SIZE: usize = GSP_PAGE_SIZE;
 
+    /// Total size of a queue, headers included.
+    pub(super) const MSGQ_SIZE: usize = size_of::<Msgq>();
+
+    /// Offset of the RX header of a queue from its TX header.
+    pub(super) const MSGQ_RX_HDR_OFFSET: usize = core::mem::offset_of!(Msgq, rx);
+
     /// Offset of the ring buffer of a queue from its TX header.
     pub(super) const MSGQ_ENTRY_OFFSET: usize = core::mem::offset_of!(Msgq, msgq);
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index ea0bde95d659..86cf62edec2b 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -50,7 +50,10 @@
         Chipset, //
     },
     gsp::{
-        cmdq::Cmdq, //
+        cmdq::{
+            Cmdq,
+            MSGQ_NUM_PAGES, //
+        },
         GSP_PAGE_SIZE,
     },
     mctp::{
@@ -702,24 +705,16 @@ fn id8(name: &str) -> u64 {
 pub(crate) struct MsgqTxHeader(bindings::msgqTxHeader);
 
 impl MsgqTxHeader {
-    /// Create a new TX queue header.
-    ///
-    /// # Arguments
-    ///
-    /// * `msgq_size` - Total size of the message queue structure, in bytes.
-    /// * `rx_hdr_offset` - Offset, in bytes, of the start of the RX header in the message queue
-    ///   structure.
-    /// * `msg_count` - Number of messages that can be sent, i.e. the number of memory pages
-    ///   allocated for the message queue in the message queue structure.
-    pub(crate) fn new(msgq_size: u32, rx_hdr_offset: u32, msg_count: u32) -> Self {
+    /// Create a new TX queue header, describing the queue layout defined by [`Cmdq`].
+    pub(crate) fn new() -> Self {
         Self(bindings::msgqTxHeader {
             version: 0,
-            size: msgq_size,
+            size: cv!(Cmdq::MSGQ_SIZE),
             msgSize: cv!(Cmdq::MSG_SIZE),
-            msgCount: msg_count,
+            msgCount: MSGQ_NUM_PAGES,
             writePtr: 0,
             flags: 1,
-            rxHdrOff: rx_hdr_offset,
+            rxHdrOff: cv!(Cmdq::MSGQ_RX_HDR_OFFSET),
             entryOff: cv!(Cmdq::MSGQ_ENTRY_OFFSET),
         })
     }

-- 
2.56.1

