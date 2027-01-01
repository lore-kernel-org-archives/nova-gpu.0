Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798800680;
	b=X5n7UEAYZCSBVbb/ACkZ7Q81OwzyR3b/DN6/8iJWWqI3muxbB5IPfmd/w+WN+0KVq8+N
	 MK8mX6HLagXvGOhbSJb3ihs31ci3c+zFyasn3vRC39Y6+6dtLOw+uEPLJmsd/EFAkPMW7
	 VVSzq96MI+LHSM3IQEonAfkW2ZnLOUWm8FZC/tkV4m/Js0dX8jblkdMwB9PiGKPTTAaxW
	 MCPLAElPPlajJqEGjM/wuQvoCTwB8rcvPjENvAHtuXz2Ni0IrArouUSHWSAA12UZbIEfB
	 gMCXRV8+t1jR4HfcuGdKVV+hYXWniQPRAMxa2eo1caY2nq/TjBr+omyjqEXXy6yl8cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800680;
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
	bh=7rwh/+4AlLpHUfHXzkWKsttwym9i/jKYuCsgg+rzqD8=;
	b=xDeFxcLUjgCOPfblogc2QQ3P64gbeQreJ2v8AqbXghCAggzNy0I7ozAFBLdHY3PPNDEO
	 Moyeb/XICGL6g+D9vRXeLZ0pzhD4MqoY2OlE65taO1VoV5gBfijQVyFeHvJdI8WRSU1XB
	 MGcpK90F5BcbYwyY6nYwSd3HqvKiYBwOvU+YmXMuiPlo1c1hyYNf3OL6Ok7++JHpc4PA4
	 WnujMzwz3fk1fecSZRIfa242B5Jp9kidqrvY7EfkLac69LkmnnsEiQBuBPEAMhob7wg4e
	 bEPrrd5XChzBhss3bngFblUdMXHXBIORPG4hddaT+VtX9Y97e3xusIObkEA7c6e/ULg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AJe3xRu6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE9D606A683
	for <nova-gpu@lists.linux.dev>; Fri,  1 Jan 2027 10:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE9D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AJe3xRu6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KluihHp0kmbq3FS8fw1dVaf0bSXZQmovl8LegOt/WNTPGH/3/TpCqol1X6+bEhZV2DN/i4Kx9gGW3dJgODBAWozwtDkpuXegoOdEGwmWcKlj6C4Y7UU8T/x7oGkP1jJH6+vEUqU8HhCMBrgeY64d640p8QZ+IIpcV2qAdej7PIDCo7hsQUq48b3Dh4SUSMOsBRQSLLdoa1lhFItdSou813levb0/C9Sl/9WkoJBjwfMi/RqMOuRgoV/7FM2teuh00SgktHPYnHzVYF96/WE/yz/U1jVrNeb4rqQvzimVavbUOJQ4ZDO4d8iF5T/4qvoOkubkLywGqJA0v5pnH+tY1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7rwh/+4AlLpHUfHXzkWKsttwym9i/jKYuCsgg+rzqD8=;
 b=KhqNUYjULltK7ueXMe3ULx1SDe1sUsPpbANmDU9pOjqyX6NDLpPLEB6Q4ky4YkycpNWCYKX1TptZendQV+0moyBdkYIwpHwWFx/GmsFxLGxhV2gA2tARMqiem43gD8asRzGFuMo5M5NLz4R9ZcrTN/uvMg7P1605mFth9beO/DKYkM15e+wu9rJiwtYofQe5mwzFYinaCSwjqs/eaZcM5VJymKgnpH+7eC4U/aIhL0FOsUZF4bakc7PqiI5eE+k05srZzl4kPX8rlCxv1eoh+UFdJL/kPIvbX8zKxbEe8fXGyneNtoMDhancSEleF80GIJFTHcnxr/3V5xW63ddpug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=garyguo.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7rwh/+4AlLpHUfHXzkWKsttwym9i/jKYuCsgg+rzqD8=;
 b=AJe3xRu6Hh7LCtHgoF7KH3qNwQoLSaRdXusk9tFBZuVw9EiLuBxWNcCumvnpkm3tvVzuqTtfzFxd6qy21Ke22FJFZfzSQKg17A5rh1voW53J0e7NSFnfeXUV5rTVrGYAOu6arM5RP39E6luGVagQ/HN1j/t/4RV35ebttOHVEDSIsLD4N+oM+Q6JGKW6DdLhnHfVSatE2XrLav2SA0xDioZZf7J/rJJvn052BAkjhyxUej17ZSpRP6WiBe6csISne+EWisdtGGdnL3cSAzfdKz83MoYbP3YvJlu/IJfNIA75RjTqvj1adCQX1ucrC+wK+qHgiLSqgThqk4L6p8PPoA==
Received: from LV3P221CA0030.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c2::16)
 by CH3PR12MB7667.namprd12.prod.outlook.com (2603:10b6:610:14f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 10:51:09 +0000
Received: from BL2PEPF000352D7.namprd02.prod.outlook.com
 (2603:10b6:408:2c2:cafe::62) by LV3P221CA0030.outlook.office365.com
 (2603:10b6:408:2c2::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Fri, 1
 Jan 2027 10:51:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BL2PEPF000352D7.mail.protection.outlook.com (10.167.254.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Fri, 1 Jan 2027 10:51:08 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 1 Jan
 2027 02:50:53 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 1 Jan
 2027 02:50:53 -0800
Received: from inno-x280 (10.127.8.9) by mail.nvidia.com (10.129.68.8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Fri, 1 Jan 2027 02:50:47 -0800
Date: Fri, 1 Jan 2027 11:50:43 +0100
From: Zhi Wang <zhiw@nvidia.com>
To: Gary Guo <gary@garyguo.net>
CC: <dakr@kernel.org>, <acourbot@nvidia.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
	<a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
	<jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <apopple@nvidia.com>,
	<nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<zhiwang@kernel.org>
Subject: Re: [PATCH v2] gpu: nova-core: wait for FSP to become idle before
 sending a command
Message-ID: <20270101115043.4edb5258@inno-x280>
In-Reply-To: <DNY64VN8MH8F.304FETD1W4GXR@garyguo.net>
References: <20261230093717.210513-1-zhiw@nvidia.com>
	<DNY64VN8MH8F.304FETD1W4GXR@garyguo.net>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D7:EE_|CH3PR12MB7667:EE_
X-MS-Office365-Filtering-Correlation-Id: 68c7f9dc-7dde-423f-89a2-08df67f52481
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|376014|82310400026|7416014|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|4143699003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	yXMOSLZ/xshN596Mj2/6ZA4hlWUxAFdHqLMfUITJDJuldfBCVs1BvUW15W29Rdzzj5kos4IUGZgM1Gvvo5Et3qQugEnrtW1WNkQ8YRY8zmxNJA/zjLdDYUX2VUsg3+YGFTBSFXCsy9wAeRWeO5u2ITehM5aPYZbqRZ3OQNqjNafem6ZKMOGDwzeenR9+ewMI5ssTUz5JcmrikEp/sHIFoVff/rLpBUBasKv/df4nQDiIXcX+1zPFbqM3raxa3EGHcgVfJJdbM6dzjjJ9+S0XF4qpk+rxibCYJlQZlkxo6iN5shklHzuHsl/UGik/DDHpwCe8hpyFxo7FLDcK3E81ZZlif86ffRthgBkilwGzVmip+2ic0SN3AbLQYyJ58faxaHJFXvCHZPm3t81Vac/jLD7tS5yBb7Eumf4vlVZTpSQ9UgC1LZUsahiYTE1YNYlcWFd/zQud+V8TABktpnx2Vy/bKCLa3YQAXUJGMRiKPre603QQ3wPwPWOtskSdhz4ObVuukAmqbhss6fUV3M30XKQme/Ao8WVGMAbrJhm50fsfUqcl0o0hf0biFoBoe4r5QG2uktOOtBMUQFBxCSBKWH+JNs1yYEkbMmXxBjRb8Vubw81LanIAURoXVZb2Pdfz+oF54060cDeQ2+qLxFKlFXa8BpP3SYhq9wp0y6iAeOOSXr54sRsiCk/dI6MA2EIVZPISDa//U6Ufa5PULpKqpA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(376014)(82310400026)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oMFzAkZWi+Yjqw6aLOZonfl51rJFYDjADQalc/jSI7Tl4UjSAbu/dHgLjB/Nj3WfU8bzD0wvcZ1kP2RDkBxUTjdOZPdI8WDtLm//M7/L18qZRSkUfbajL7JKrmFkYUPwtiSK+7wQ7EmeF8aMpA+iiJ9Us9KLle6Lu3EljsiReJMX7TIiWLQI0JLzL6N5t3XxR4XD3efZes6DNLSyd0z/xFO+SnCraKeEhuPY8Cfi6ewcJqg6pMYFMK8ARZ97nPcyI+DsLum0mww6pV/+JuVBLatKhbxBgFZlbebLvo0hS8zb1WsvkwzvkpkcjandUv1iDITyrY7bU4/nDUAPZOvEPLobxd40xwjThGD2bfmgaTJOWFbTNU94WjVCibnZ+ER12KjB2FNI2mB32lULm3vN/i2D8SvfoGDjO7MS/lBvEGE8NaDUPVjElu6GUmq7Zk2H
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 10:51:08.5351
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68c7f9dc-7dde-423f-89a2-08df67f52481
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D7.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7667

On Wed, 30 Dec 2026 15:22:21 +0000
"Gary Guo" <gary@garyguo.net> wrote:

> On Wed Dec 30, 2026 at 9:37 AM GMT, Zhi Wang wrote:
> > FSP may still be busy after the driver has consumed the response to
> > the previous command. In this case, the message queue is empty
> > while the command queue still has HEAD != TAIL.
> >
> > Writing the next command to the shared EMEM at this point can race
> > with FSP finishing the previous command. With the clock boost
> > series [1], nova-core sends CapsQuery during probe, reads the
> > response and sends the PRC command (ReadVgpuMode) without checking
> > whether FSP has emptied the command queue. On my GB202, this always
> > causes the PRC command to fail with error 0x202 when loading
> > nova-core.
> 
> I think you could include the ASCII diagram you sent in last version
> in the commit message.
> 

Sure.

> >
> > Wait for both the queues to become empty before writing the next
> > command to EMEM, as OpenRM does.
> > +    /// Returns whether the command and message queues on
sni> > channel
> > 0 are both empty.
> > +    fn is_idle(&self) -> bool {
> > +        // Only one command is outstanding at a time. Once the
> > host has
> > +        // consumed the response, each queue can only transition
> > from
> > +        // non-empty to empty until the next command is submitted.
> > +        // Therefore, the queue pointers need not be read
> > atomically.
> > +        let cmd_head =
> > self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0)).address();
> > +        let cmd_tail =
> > self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0)).address();
> > +        let msg_head =
> > self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).val();
> > +        let msg_tail =
> > self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).val();
> 
> Is the msgq check required? Also, I think PFSP_QUEUE_HEAD is always
> zero?
> 

As for PFSP_QUEUE_HEAD, I also observed it to be zero on my GB202.
However, OpenRM explicitly mentions that FSP sets QUEUE_HEAD equal to
TAIL after receiving each packet [1]. I'm not sure we can assume HEAD
is always zero across all supported platforms and firmware versions.

I'd prefer to keep both checks consistent with OpenRM.

[1]
https://github.com/NVIDIA/open-gpu-kernel-modules/blob/615.71.09/src/nvidia/src/kernel/gpu/fsp/arch/hopper/kern_fsp_gh100.c#L285-L289

> > +
> > +        cmd_head == cmd_tail && msg_head == msg_tail
> > +    }
> > +
> >      /// Writes `packet` to FSP EMEM and updates the queue pointers
> > to notify FSP.
> 
> Add a newline here to separate one-line description from details.
> 
> Best,
> Gary
> 
> > +    /// Waits for both queues to become empty before writing
> > `packet`. Returns `ETIMEDOUT` if
> > +    /// either queue remains busy.
> >      ///
> >      /// Returns `EINVAL` if `packet` is empty or its length is not
> > 4-byte aligned. pub(crate) fn send_msg(&mut self, packet: &[u8]) ->
> > Result { if packet.is_empty() {
> >              return Err(EINVAL);
> >          }
> > +        read_poll_timeout(
> > +            || Ok(self.is_idle()),
> > +            |&idle| idle,
> > +            Delta::from_micros(100),
> > +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
> > +        )?;
> >  
> >          self.write_emem(packet)?;
> >  
> > diff --git a/drivers/gpu/nova-core/fsp.rs
> > b/drivers/gpu/nova-core/fsp.rs index f4581eaca36f..34a74a2a66be
> > 100644 --- a/drivers/gpu/nova-core/fsp.rs
> > +++ b/drivers/gpu/nova-core/fsp.rs
> > @@ -450,7 +450,9 @@ fn send_sync_fsp<M>(&mut self, dev:
> > &device::Device, msg: &M) -> Result<KVec<u8> where
> >          M: MessageToFsp,
> >      {
> > -        self.falcon.send_msg(msg.as_bytes())?;
> > +        self.falcon.send_msg(msg.as_bytes()).inspect_err(|e| {
> > +            dev_err!(dev, "FSP send error: {:?}\n", e);
> > +        })?;
> >  
> >          let response_buf = self.falcon.recv_msg().inspect_err(|e| {
> >              dev_err!(dev, "FSP response error: {:?}\n", e);
> 
> 

