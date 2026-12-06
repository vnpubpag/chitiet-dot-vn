<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_CTT50">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/>
					</div>
					<div class="align-c">Cơ quan thu: <xsl:value-of select="BLai/DLBLai/TTChung/CQThu"/>
					</div>
				</td>
				<td width="40%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					
					</div>
				</td>
				<td width="30%">
					<div class="align-l">
						<div><b>Mẫu số: CTT50</b>
								<!-- <xsl:value-of select="$mauTBao"/> -->
							 <br/>
                        <i><span class="mtatentkhai" style="font-size:9pt">
						(Ban hành kèm theo Thông tư số số 32/2025/TT-BTC ngày 31 tháng 5 năm 2025 của Bộ Tài chính) </span></i>
                            
						</div>
						<br/>
					</div>
					<div class="align-l">Ký hiệu: <b>25T</b></div>
					<div class="align-l">Số: <b><xsl:value-of select="BLai/DLBLai/TTChung/SCTu"/></b>
					</div>
				</td>
			</tr>

			<tr>
				<td colspan="3" align="center">
					<b>BIÊN LAI THU THUẾ</b><br/>
					<br/><br/>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
 <xsl:template name="tkhaiFooter_CTT50">
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td colspan="1" width="30%" align="center">
					<b/>
					<br/>
					<br/>
					<br/><!-- <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/CBUNThu"/> -->
				</td>
				<td colspan="1" width="30%" align="center">
					<b/>
					<br/>
					<br/>
					<!-- <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/CBUNThu"/> -->
				</td>
				<td colspan="1" width="40%" align="center">
				<i><xsl:value-of select="BCTHSDBLai/DLBLai/TTChung/DDanh"/>,
				ngày <xsl:value-of select="substring-after(substring-after(BCTHSDBLai/DLBLai/TTChung/NLap,&quot;-&quot;),&quot;-&quot;)"/>
				tháng <xsl:value-of select="substring-before(substring-after(BCTHSDBLai/DLBLai/TTChung/NLap,&quot;-&quot;),&quot;-&quot;)"/>
				năm <xsl:value-of select="substring(BCTHSDBLai/DLBLai/TTChung/NLap,0,5)"/></i>
				<br/>
					<b>NGƯỜI THU TIỀN</b>
					<br/>
					<br/>
					<br/>
					<xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/CBUNThu"/>
				</td>	
			</tr>

		</table>
	</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="ndtkhaihddt" select="TKhai/DLTKhai/NDTKhai"/>
	<xsl:variable name="moTaBieuMau" select="''"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	  <xsl:call-template name="tkhaiHeader_CTT50">
		<xsl:with-param name="MSo" select="'CTT50'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
					<table class="tkhai_table">
						<tr>
								<td colspan="2" class="align-l">
									Tên người nộp thuế: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/TTNNT/Ten"/>
								<br/>
									Mã số thuế: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/TTNNT/MST"/>
								<br/>
									Mã thửa đất: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/TTNNT/MaPNN"/>
									<br/>
									Địa chỉ thửa đất: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/TTNNT/DChi"/>
								</td>
						</tr>
						<tr>
								<td class="align-l">
									Căn cứ thông báo nộp thuế của: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/CCu/DVTBao"/>
									<br/>
									Số: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/CCu/STBao"/> ngày  <xsl:value-of select="ihtkk:stringDatetime(BCTHSDBLai/DLBLai/NDBLai/CCu/NTBao,'dd')"/> 
										tháng <xsl:value-of select="ihtkk:stringDatetime(BCTHSDBLai/DLBLai/NDBLai/CCu/NTBao,'mm')"/>
										  năm <xsl:value-of select="ihtkk:stringDatetime(TBCTHSDBLai/DLBLai/NDBLai/CCu/NTBao,'yyyy')"/>
										  <br/>
									Nội dung thu: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/CCu/NDThu"/>
								</td>
								<td class="align-l">
									Số thuế phải nộp theo thông báo: <xsl:value-of select="ihtkk:formatNumber(BCTHSDBLai/DLBLai/NDBLai/TToan/STNKNay)"/>
									<br/>
									Số tiền chậm nộp: <xsl:value-of select="ihtkk:formatNumber(BCTHSDBLai/DLBLai/NDBLai/TToan/STCNop)"/>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l"> 
								Tổng cộng số thuế phải nộp: <xsl:value-of select="ihtkk:formatNumber(BCTHSDBLai/DLBLai/NDBLai/TToan/TCSTNop)"/>
								<br/>
								Số tiền bằng chữ: <xsl:value-of select="BCTHSDBLai/DLBLai/NDBLai/TToan/STBChu"/>.
								</td>
						</tr>
				</table> 	
			</div>		
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_CTT50"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>