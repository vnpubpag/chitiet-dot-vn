<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_BC26_BLDT">
		<xsl:param name="MSo"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>  
		<xsl:variable name="ttchungctdt" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/>
		<div class="header_div">
			<table class="ttinnnt_table">			
			<tr>
			<td style="width:1%;text-align:center"/>
				<td style="width:99%; vertical-align: top;" align="top">
						<div style="width:200px" class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$MSo"/>
								
								</b>
                    </div>
						</div>
				</td>
			</tr>
		
			<tr>
					<td style="width:90%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
            </td>
           
            </tr>
				
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttchungctdt/Ten,$smallcase,$uppercase)"/>
					</td>
					</tr> 
					
					<tr>
					<td style="width:90%;text-align:center">
						<b/> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue_hddt($kyKKhaihddt,$kieuKyhddt,$ttchunghddt1/NLap,$ttchunghddt1/NLap)"/>
					</td>
				</tr> 
				
				
				
			</table>
			
			<table class="ttinnnt_table">
			
			    <tr>
					<td>
						1. Tên đơn vị:  <xsl:value-of select="$ttchungctdt/TDVi"/>  
					</td>
				</tr>
				<tr>
					<td colspan="3">
						2. Mã số thuế (nếu có):  <xsl:value-of select="$ttchungctdt/MST"/> 
					</td>
				</tr>
				<tr>
					<td colspan="3">
						3. Địa chỉ:  <xsl:value-of select="$ttchungctdt/DChi"/> 
					</td>
				</tr>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_BC26_BLDT">
	<xsl:variable name="nlap" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/>
	<xsl:variable name="kskthue" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/>
	<br/><span> Cam kết báo cáo tình hình sử dụng biên lai trên đây là đúng sự thật, nếu sai, đơn vị chịu hoàn toàn trách nhiệm trước pháp luật. </span>
	
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="substring-after(substring-after($nlap/NLap,&quot;-&quot;),&quot;-&quot;)"/> tháng <xsl:value-of select="substring-before(substring-after($nlap/NLap,&quot;-&quot;),&quot;-&quot;)"/> năm <xsl:value-of select="substring($nlap/NLap,0,5)"/></i>
				
			
				
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					<br/> <br/>
					
				</td>
				<td colspan="1" width="30%">
					 <br/>
				</td>
		
				<td width="100%" class="align-c">
				<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI ĐIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				<br/>
				<i>(Chữ ký số, chữ ký điện tử của người nộp thuế)</i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="ndtkhaihddt" select="BCTHSDBLai/DLBCTHSDBLai/NDBCTHSDBLai"/>
	<xsl:variable name="moTaBieuMau" select="''"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	
	  <xsl:call-template name="tkhaiHeader_BC26_BLDT">
		<xsl:with-param name="MSo" select="'BC26/BLĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
					<div class="align-r"><i>Đơn vị tính: Việt Nam Đồng</i></div>				
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Tên loại biên lai</b></td>
						   <td class="align-c"><b>Ký hiệu mẫu biên lai</b></td>
						   <td class="align-c"><b>Ký hiệu biên lai</b></td>
						   <td class="align-c"><b>Số biên lai sử dụng trong kỳ</b></td>
						   <td class="align-c"><b>Tổng tiền thuế, phí, lệ phí trong kỳ</b></td>						   
						 </tr>
						 
						 <tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>										   
						 </tr>	
						 						 						 
						 <xsl:for-each select="$ndtkhaihddt/DLieu">
								 <xsl:variable name="currentRows" select="position()"/>					
         												
								<tr>
								 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
								 <td class="align-l"><xsl:variable name="loai" select="TLoai"/>
											<xsl:choose>    
											<xsl:when test="$loai = '1'">Biên lai thu phí, lệ phí không có mệnh giá</xsl:when>    
											<xsl:when test="$loai = '2'">Biên lai thu phí, lệ phí có mệnh giá</xsl:when>    
											<xsl:otherwise><xsl:value-of select="$loai"/></xsl:otherwise>
											</xsl:choose>																  								  
								  </td>									 
								  <td class="align-l"><xsl:value-of select="KHMCTu"/></td>
								  <td class="align-l"><xsl:value-of select="KHCTu"/></td>
								  <td class="align-l"><xsl:value-of select="ihtkk:formatNumber(SLuong)"/></td>
	      						  <td class="align-l"><xsl:value-of select="ihtkk:formatNumber(TgTien)"/></td>								 								
								 
								 </tr>
																					 
						 </xsl:for-each>					 
																		
 			 </table>
			 			 
		 </div>		
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_BC26_BLDT"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>