<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_02_TB_TEM">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						
						<xsl:value-of select="translate(TBaoThueDTu/TBaoThue/NDungTBao/tenCQT_captren,$smallcase,$uppercase)"/><br/>
					<b><xsl:value-of select="translate(TBaoThueDTu/TBaoThue/TTinChung/CQT/tenCQT,$smallcase,$uppercase)"/></b><br/>
						 ------------------------<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="TBaoThueDTu/soTbao/so"/>/TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					-------------------------<br/>
					<i><xsl:value-of select="TBaoThueDTu/TBaoThue/NDungTBao/diaDanh"/>, ngày <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/soTbao/ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/soTbao/ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/soTbao/ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/>
					<br/>
					<b>THÔNG BÁO</b><br/>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y'"> 	<b>Thông báo về việc chấp nhận <xsl:value-of select="TBaoThueDTu/TBaoThue/NDungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/></b>
						</xsl:if>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'"> 	<b>Thông báo về việc không chấp nhận <xsl:value-of select="TBaoThueDTu/TBaoThue/NDungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/></b>
						</xsl:if>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="sotbThue" select="TBaoThueDTu/soTbao"/>
		
		<xsl:variable name="ttinCQT" select="TBaoThueDTu/TBaoThue/TTinChung/CQT"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 23/2021/TT-BTC ngày 30/03/2021 của Bộ trưởng Bộ Tài chính'"/>

		<xsl:call-template name="tbaoHeader_02_TB_TEM">
			<xsl:with-param name="mauTBao" select="'02/TB/TEM'"/>
			<xsl:with-param name="soTBao" select="$sotbThue/so"/>
			<xsl:with-param name="ngayTBao" select="$sotbThue/ngayTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>

		</xsl:call-template>
		<br/>
		
				<div>          Kính gửi: <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></div>
				<div>          Mã số thuế của NNT: <xsl:value-of select="$NNhanTBaoThue/maNNhan"/></div>
				<div>          Căn cứ <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/> của Người nộp thuế (NNT) gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetimeTEM($ndungTBao/ngayNopThucTe,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetimeTEM($ndungTBao/ngayNopThucTe,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetimeTEM($ndungTBao/ngayNopThucTe,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetimeTEM($ndungTBao/ngayNopThucTe,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetimeTEM($ndungTBao/ngayNopThucTe,'yyyy')"/>.</div>
					
				<xsl:if test="$ndungTBao/trangThai='N'">
						<div>          Cơ quan thuế thông báo không chấp nhận <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/> của NNT.</div>
					
						
						<div>          Lý do không chấp nhận: <xsl:value-of select="$ndungTBao/LyDo/CTietLyDo/tenLoi"/>.</div>
						
				</xsl:if>	
				<xsl:if test="$ndungTBao/trangThai='Y'">
						<div>          Cơ quan thuế thông báo chấp nhận <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/> của NNT.</div>
							
				</xsl:if>
						
			
						
		 
		<div>          Cơ quan thuế thông báo để người nộp thuế biết, thực hiện./.</div>		
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
		
			
				
				<td width="35%">
				
					        <b>Nơi nhận:</b><br/> 					
					        - Như trên;<br/>	
					        - Lưu: VT, 
				</td>
				<td width="25%"/>
				
					<td width="40%" class="align-c">
					<b>THỦ TRƯỞNG CƠ QUAN THUẾ</b>
					<br/>
					<b>RA THÔNG BÁO</b>
					<br/>
					<i> (Chữ ký số của Thủ trưởng cơ quan thuế)</i>
					</td>
				<br/>
				<br/>
				<br/>
				<br/>
				<br/>
				
			
		
			
		
		
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>		
	</xsl:template>		
</xsl:stylesheet>