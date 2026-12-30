Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798618680;
	b=HkovhA0bC2cWWLrZjEZsrkwf1dGCk5+UkMbz3pTrPEw2R5/e8F11J1xQUGyXGRp5zc86
	 EVuiolqRKYxMIg7fH9kAhTzpowYvdXQwmkGFXadZZd/ZgcZqqjGs5BfibHniY4SSSg/t3
	 h/YRSI2Xu8csRY3IKbPFsvAtX5KBHidMFO42kHnurLGsUTHfQmF1e5dJWTxCOXYpYpDhB
	 EXg6F2VubEkdfhoQG8vt/JJnobe0Ra2iXx2Kq3oIdXjqw/aZzncNCRsKrX1PZjoeFQgok
	 yIDcGTnTSYRXmyVuMlSfTDU3pwhHzntkqO0pi1M58fQgjTE41MP+M0EIsclrJvPdTPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618680;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uhw1ad3CO2GT+XL4ieB1uHS6+V+SEM/S7n7ud71mtyA=;
	b=HeYKX9ZE7QAFe5fGaHWKPUJPq9pqPt0oawWcgTjcLGELoTys/Gq+nVMImvAQFOX9zscv
	 sNyEeiaQ5BYCF2YF9YZLao1m39hACM64JAX5Tl1SiBVIAQjEjv2YSFC1wjtQqvD7kzADn
	 GIVl+j0o85ErGKBKt9DyrpaGiMbpby5Qyc5A+7Uoa30sEfVDPPmAUO/b9NrPy0hx86SP+
	 n+yQHBNGJNhot9rM3szigpNfAwUKmWElkpxwcb8qkJKRF8QobYJaVE1Hl/9+u1J348SLI
	 HyziQjJOeRUdVFBvZm1D2Xb4Q+yT3ska/J81S0Qo3HRu7iUk9wy8Aihx3CGEr45KEtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="e/neLUZE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.56
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013056.outbound.protection.outlook.com [40.93.196.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC6C606A335
	for <nova-gpu@lists.linux.dev>; Wed, 30 Dec 2026 08:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC6C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e/neLUZE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DkL9SrIz3GZ6DYL4ohN+Fx5YTOFQ/7Po2z0VFcQotEWs8Y53P5lSjUQVyVQh9UhfloOvJxLF/6enFs52hhISPE8RqThly1Q9fLIeaAEXJ4xjUBKKE9vwjgtjQUT9oFalLYV0PvCioBvyMwxvbuMESf3EfuVNruidcOyMdbLmdv4Q53yhajWRRggkFsTfBsOY6GmjFvpPVN9wE2fHOGX08LcThwspI6LVF/hgk1ldDUSvKJSt6qC+rToAs9Cnm3ShPl0cyrFjoeZ8S9/8SKy2gsKSaoujP3rH55tmob5jqnFhm4Ej5IDg3jeAm7v1FjSf5eztLw+LN9CKR8NjFw+M2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uhw1ad3CO2GT+XL4ieB1uHS6+V+SEM/S7n7ud71mtyA=;
 b=cSm/tLxto7An2v1Yvw2EbMT1rEG1qug6KAwjob+Hi9hzkowFfh6KJ+aUz2x6GAKzH7dijdiAKlg5sa4n2PC31UmOLGH8P1lY3UGeFqUn1n2C8QvTcOPs0HCWlheYhV7y3bUZgadxZ0D6YgT4BBRM01OAWDFDg2LkDyMKhzI7DZTq9GHmfiiqzPA3U7BXh3rZyFLyg8F127bredNfWcwM3Jrz8Ei9IYKz+9dVJuP9znPDsH9XPrhbh67HzL9D/4V4OpdeBzB82pFGLDXXmfVw5DYPQERU/2qeZFk6HfQ6TDjCNfM6r6QjNZUI+6fn+ak5IapAfqA6Z8TRWUVURgZORQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uhw1ad3CO2GT+XL4ieB1uHS6+V+SEM/S7n7ud71mtyA=;
 b=e/neLUZE01yftgbzkaUQkmBcxe3Fu29KcgFeeF/2V9q+wPw2SB2dSeMvhulD2nHNLKyj8JCR+jYpjygCJrYL2IwMVhSNfmgl7p51jSCD8aQ77C4+uHwu/HNvkP/vBIjaFGENZskDq1Nb6v352iLV10CJPT0Ao0wy8prP9F/ie2LzYWcFy/e2gi5rZfmSY/i9YxXVSQsX9fPfHlj/93cPMkIQRjFwDeg1kNt8GV0RLsZAKcE8NflGX/qEBWnbyuaNF/SuBTZEihe3SYwYzUUXA0MRDve9iSuSW3FHWjzT4+CYBgYGLF56bd1PrIJtmMdGmLPZ5nCz3vnZWvOzOGuhmA==
Received: from MW4PR03CA0202.namprd03.prod.outlook.com (2603:10b6:303:b8::27)
 by DS7PR12MB8250.namprd12.prod.outlook.com (2603:10b6:8:db::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 08:17:52 +0000
Received: from CO1PEPF00018867.namprd03.prod.outlook.com
 (2603:10b6:303:b8:cafe::a1) by MW4PR03CA0202.outlook.office365.com
 (2603:10b6:303:b8::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 08:17:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CO1PEPF00018867.mail.protection.outlook.com (10.167.249.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 08:17:52 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 00:17:37 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 00:17:36 -0800
Received: from inno-x280 (10.127.8.12) by mail.nvidia.com (10.129.68.10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 30 Dec 2026 00:17:30 -0800
Date: Wed, 30 Dec 2026 09:17:27 +0100
From: Zhi Wang <zhiw@nvidia.com>
To: John Hubbard <jhubbard@nvidia.com>
CC: <dakr@kernel.org>, <acourbot@nvidia.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
	<lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
	<tmgross@umich.edu>, <ecourtney@nvidia.com>, <apopple@nvidia.com>,
	<nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<zhiwang@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: wait for FSP to become idle before
 sending a command
Message-ID: <20261230091727.047d7520@inno-x280>
In-Reply-To: <f7d72dfb-2f86-478e-9a34-b3c6c9c1a254@nvidia.com>
References: <20261229090952.3742729-1-zhiw@nvidia.com>
	<f7d72dfb-2f86-478e-9a34-b3c6c9c1a254@nvidia.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018867:EE_|DS7PR12MB8250:EE_
X-MS-Office365-Filtering-Correlation-Id: 21bc1016-47c6-4949-362c-08df664d661e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|7416014|376014|1800799024|5023799004|11063799006|4143699003|56012099006|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tlfrzo3UyAL7lxM57SwPcLWEyOL7Bhbx8pypj9qTrgfk+Vt+n0Q3E5sPQOo6oiN9F7Pkoj1JEIMIb0/DlROtO017+XGXThqmnHB2vZpVfR88KU/RKOMviPJ+kdDTS4iY778jxTEUjyVLnIKpJvfH6UF+y+61nNExVjF0sCpAv4IDtSzm/pXtgQU1ykVOTDJBAN0Xg151FJl/y1WqjqKQyQQ0WJle22VH3/HYqG2it0xDrdYAfWdLkE46Fnd5FUpxrC/ABkXWIzBHmMyVSUbR7V7wfEmFBbtLmQ5gEZljC51KyhmYrugXXIj6tc9R/ZDUvmNF0siv08fL2wu4f35QnpvkxNd9d4VZ4sbZ6AQxBJ/LF+HxwwtBNhqf8v3p8Ak9O2d4WbLI8Ks+ZM4Udv1CchLAgDRXWu2NXTCSk8AzqEhvE/EQSIKWcz/UpSyB38i89RfE8yOE3Z+8Gysa52PoRymZqUioD/V/Q9GPP7i/A9cuiY2IEYQOHuAClXDckdCv2VNVqJdIah0ylfiVZoe1sLVgZHY3D7qJcJJ1IqdQ3KIodUxioPLlF3yGR1NxjVJq4BCibGuS8ANpnUr5f9BcLZoCp8cdppPeUkxufSkQcScxGpHapDzraG1FMtpiL2EcMxhWjR6pMlX0W4rWIGLybTjQN/VjV4Q4qW7sVdkdaq5bblHQcyLrVfROtCsSxL+KqiOogeEBgMzFRUoZ3W+Kkg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(7416014)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OUa/Wj/MoEXn3p+pGr7Ft9veNM55Tm1ueCGB+W7W3KwMt0xjYlUsp57AjVgRf9QiR8l+LgW5YXg5dM2Cajk57dXtZ5ueNlf9uyA8r46+VB6Dnw2QivLnuO+9Y0E6FWxNKNPNs3MD7rsWQlGaIw1fDyMCZIbpLL4z21XVUP5W6Gq7R7Ol66qeWDZxa6waEIXVBXcO7bIDk1kClrT22zjiJwg5QwDtGF84flYClRnuORC2BqnjB3/Wz0NJwWWeM6lTzRITdxS90YX8kE7fXmGIA5KIQu41CiynIEzIdEdvuankQ8aiQShEUNRQhsMqx96tXeSPiBh6Q+2zJN9IdgU5TRCERn/2eX3yqZ+c86aPmOOG1P6A2uCsxb3kBE2q8/AX1nzTVyBsVDRELgUEIVkxtcGtGJTOwKk4hPGDGES2riOnoGDSDD2Ra8kTAmM7Q7VB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 08:17:52.0698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21bc1016-47c6-4949-362c-08df664d661e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018867.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8250

On Tue, 29 Dec 2026 15:53:17 -0800
John Hubbard <jhubbard@nvidia.com> wrote:

> On 12/29/26 1:09 AM, Zhi Wang wrote:
> > FSP may still be busy after the driver has consumed the response to
> > the previous command. In this case, the message queue is empty
> > while the command queue still has HEAD != TAIL.
> > 
> > Writing the next command to the shared EMEM at this point can race
> > with FSP finishing the previous command. On my GB202, this always
> > causes PRC command (ReadVgpuMode) after CapsQuery to fail with
> > error 0x202.
> 
> 
> Hi Zhi,
> 
> This sounds reasonable, although it would be a nice touch if you could
> more precisely explain the steps that reproduce this failure: who does
> what, in what order, in order to get into this state? I can't quite
> make it out from the above.
> 

Perhaps the sequence diagram below will help a bit. I encounter this
when testing Alex's clock boost series. The problem shows up when
booting up the kernel on my GB202. Will update the code according to
your suggestion.

Before:

    CPU (nova-core)              EMEM                 FSP
          |                        |                    |
          |     Write CapsQuery    |                    |
          |----------------------->|                    |
          |     CMDQ = [0, 8]      |                    |
          |-------------------------------------------->|
          |                        |                    |
          |                        |    Read CapsQuery  |
          |                        |<-------------------|
          |                        |                    |
          |                        |    Write Response  |
          |                        |<-------------------|
          |                        |                    |
          |     Read Response      |                    |
          |<-----------------------|                    |
          |     MSGQ = [0, 0]      |                    |
          |                        |                    |
          |   +-------------------------------------+   |
          |   | CMDQ = [0, 8]  BUSY                 |   |
          |   | MSGQ = [0, 0]  EMPTY                |   |
          |   +-------------------------------------+   |
          |                        |                    |
          |     Write PRC          |                    |
          |----------------------->|  <-- Too early!    |
          |     Update CMDQ        |                    |
          |-------------------------------------------->|
          |                        |                    |
          |                        |    Write Response  |
          |                        |<-------------------|
          |     Read Response      |                    |
          |<-----------------------|                    |
          |                        |                    |
          |     ERROR: 0x202       |                    |
          X                        |                    |

After:
    CPU (nova-core)              EMEM                 FSP
          |                        |                    |
          |     Write CapsQuery    |                    |
          |----------------------->|                    |
          |     CMDQ = [0, 8]      |                    |
          |-------------------------------------------->|
          |                        |                    |
          |                        |    Write Response  |
          |                        |<-------------------|
          |     Read Response      |                    |
          |<-----------------------|                    |
          |     MSGQ = [0, 0]      |                    |
          |                        |                    |
          |     is_idle()          |                    |
          |     CMDQ = [0, 8]      |                    |
          |     MSGQ = [0, 0]      |                    |
          |     false              |                    |
          |                        |                    |
          |     ... polling ...    |                    |
          |                        |                    |
          |                        |    Reset CMDQ      |
          |                        |    CMDQ = [0, 0]   |
          |                        |                    |
          |     is_idle()          |                    |
          |     CMDQ = [0, 0]      |                    |
          |     MSGQ = [0, 0]      |                    |
          |     true               |                    |
          |                        |                    |
          |     Write PRC          |                    |
          |----------------------->|                    |
          |     Update CMDQ        |                    |
          |-------------------------------------------->|
          |                        |                    |
          |                        |    Write Response  |
          |                        |<-------------------|
          |     Read Response      |                    |
          |<-----------------------|                    |
          |                        |                    |
          |     SUCCESS: 0x1       |                    |
          V                        |                    |


> Basically, nova-core writes each FSP command without checking that
> the FSP is done with the previous command?
> 
> > 
> > Wait for both the queues to become empty before writing the next
> > command to EMEM, as OpenRM does.
> > 
> > Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> > ---
> >  drivers/gpu/nova-core/falcon/fsp.rs | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/gpu/nova-core/falcon/fsp.rs
> > b/drivers/gpu/nova-core/falcon/fsp.rs index
> > 8e1236ae83e8..058657eaa4d8 100644 ---
> > a/drivers/gpu/nova-core/falcon/fsp.rs +++
> > b/drivers/gpu/nova-core/falcon/fsp.rs @@ -140,6 +140,15 @@ fn
> > poll_msgq(&self) -> Result<u32> { }
> >      }
> >  
> > +    fn is_idle(&self) -> bool {
> > +        let cmd_head =
> > self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0)).address();
> > +        let cmd_tail =
> > self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0)).address();
> > +        let msg_head =
> > self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).val();
> > +        let msg_tail =
> > self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).val(); +
> > +        cmd_head == cmd_tail && msg_head == msg_tail
> > +    }
> > +
> >      /// Writes `packet` to FSP EMEM and updates the queue pointers
> > to notify FSP. ///
> >      /// Trailing bytes shorter than a 32-bit word are zero-padded
> > in EMEM.
> 
> 
> Let's update that comment documentation to reflect that this can now
> fail with a timeout. I suggest this:
> 
> diff --git a/drivers/gpu/nova-core/falcon/fsp.rs
> b/drivers/gpu/nova-core/falcon/fsp.rs index
> 058657eaa4d8..fd4485ff32e1 100644 ---
> a/drivers/gpu/nova-core/falcon/fsp.rs +++
> b/drivers/gpu/nova-core/falcon/fsp.rs @@ -151,9 +151,11 @@ fn
> is_idle(&self) -> bool { 
>      /// Writes `packet` to FSP EMEM and updates the queue pointers
> to notify FSP. ///
> -    /// Trailing bytes shorter than a 32-bit word are zero-padded in
> EMEM.
> +    /// Waits for the command and message queues to become empty
> before writing `packet`. Trailing
> +    /// bytes shorter than a 32-bit word are zero-padded in EMEM.
>      ///
> -    /// Returns `EINVAL` if `packet` is empty or too large to
> address in the queue.
> +    /// Returns `EINVAL` if `packet` is empty or too large to
> address in the queue, or `ETIMEDOUT`
> +    /// if the queues do not become empty before the timeout.
>      pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
>          if packet.is_empty() {
>              return Err(EINVAL);
> 
> 
> > @@ -154,6 +163,13 @@ pub(crate) fn send_msg(&mut self, packet:
> > &[u8]) -> Result { // Update queue pointers. TAIL points at the
> > last DWORD written. let tail_offset = u32::try_from(padded_len -
> > 4).map_err(|_| EINVAL)?; 
> > +        read_poll_timeout(
> > +            || Ok(self.is_idle()),
> > +            |&idle| idle,
> > +            Delta::from_micros(100),
> > +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
> > +        )?;
> 
> 
> Now that send_msg() can timeout, let's add a log message to the
> caller, so that we have some hint about what failed:
> 
> diff --git a/drivers/gpu/nova-core/fsp.rs
> b/drivers/gpu/nova-core/fsp.rs index d4232b695455..48263a36f1ab 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -504,7 +504,9 @@ fn send_sync_fsp_status<M>(
>      where
>          M: MessageToFsp,
>      {
> -        self.falcon.send_msg(msg.as_bytes())?;
> +        self.falcon.send_msg(msg.as_bytes()).inspect_err(|e| {
> +            dev_err!(dev, "FSP send error: {:?}\n", e);
> +        })?;
>  
>          let response_buf = self.falcon.recv_msg().inspect_err(|e| {
>              dev_err!(dev, "FSP response error: {:?}\n", e);
> 
> 
> > +
> >          self.write_emem(packet);
> >  
> >          self.bar.write(
> 
> 
> Admin note, perhaps more for Alex:
> 
> This applies only on top of the clock boost series, because patch 2/5
> there changes the same lines. The missing wait is older than that
> series, so this fix could go in first, based on drm-rust-next, with:
> 
> Fixes: ab42c32347ef ("gpu: nova-core: Hopper/Blackwell: add FSP
> message infrastructure")
> 
> thanks,

