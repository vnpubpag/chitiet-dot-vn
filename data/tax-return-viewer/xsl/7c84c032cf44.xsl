<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_04_SS_CTDT_TT91">
		<xsl:param name="MSo"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>  
		<xsl:variable name="dltbao" select="TBao/DLTBao"/>
		<div class="header_div">
			<table style="width:100%">
				<tr>
					<td/>
					<td style="vertical-align: top;" align="top">
						<div class="bieu_mau_div" style="width: 30%; float: right;">
							<div>Mẫu số: <b>
									<xsl:value-of select="$MSo"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table style="width:100%" class="ttinnnt_table">			
			<tr>
					<td style="text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
           
            </tr>
				
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($dltbao/Ten,$smallcase,$uppercase)"/>
					</td>
				</tr>
				
				<tr>
					<td class="align-c" style="font-weight:Bold">Kính gửi: <xsl:value-of select="$dltbao/TCQT"/></td>
				</tr>
				
			</table>
			
			<table class="ttinnnt_table">
			
			    <tr>
					<td>
						Tên tổ chức, cá nhân lập chứng từ: <xsl:value-of select="$dltbao/TNNT"/>  
					</td>
				</tr>
				<tr>
					<td colspan="3">
						Mã số thuế:  <xsl:value-of select="$dltbao/MST"/> 
					</td>
				</tr>
				<tr>
					<td>
						Tổ chức, cá nhân lập chứng từ thông báo về việc chứng từ điện tử đã lập sai như sau: 
					</td>
				</tr>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_04_SS_CTDT">
	<xsl:variable name="ntbao" select="TBao/DLTBao"/>
	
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
				<i><xsl:value-of select="$ntbao/DDanh"/>, ngày <xsl:value-of select="substring-after(substring-after($ntbao/NTBao,&quot;-&quot;),&quot;-&quot;)"/> tháng <xsl:value-of select="substring-before(substring-after($ntbao/NTBao,&quot;-&quot;),&quot;-&quot;)"/> năm <xsl:value-of select="substring($ntbao/NTBao,0,5)"/></i>
				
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
				<b>TỔ CHỨC, CÁ NHÂN LẬP CHỨNG TỪ</b>
				<br/>
				<i>(Chữ ký số tổ chức, cá nhân lập chứng từ)</i>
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
		<xsl:variable name="loai" select="TBao/DLTBao/Loai"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:call-template name="tkhaiHeader_04_SS_CTDT_TT91">
			<xsl:with-param name="MSo" select="'04/SS-CTĐT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
									
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>						  
						   <td class="align-c"><b>Ký hiệu mẫu chứng từ</b></td>
						   <td class="align-c"><b>Ký hiệu chứng từ</b></td>
						   <td class="align-c"><b>Số chứng từ điện tử</b></td>
						   <td class="align-c"><b>Ngày lập chứng từ</b></td>
						   <td class="align-c"><b>Loại chứng từ điện tử</b></td>		
						   <td class="align-c"><b>Thông báo/Giải trình</b></td>	
						   <td class="align-c"><b>Lý do</b></td>						   
						 </tr>
						 
						 <tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>
						   <td class="align-c">(7)</td>
						   <td class="align-c">(8)</td>						   
						 									   
						 </tr>	
						 						 						 
						 <xsl:for-each select="TBao/DLTBao/DSCTu/CTu">
								 <xsl:variable name="currentRows" select="position()"/>																	
								<tr>
							<td class="align-c"><xsl:value-of select="STT"/></td>							
							<td class="align-l"><xsl:value-of select="KHMSCTu"/></td>
							<td class="align-l"><xsl:value-of select="KHCTu"/></td>
							<td class="align-l"><xsl:value-of select="SCTu"/></td>
							<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(NLap,'dd/mm/yyyy')"/></td>														
							<td class="align-l">
								<xsl:if test="LCTDT ='1'">
									Chứng từ điện tử khấu trừ thuế TNCN theo Nghị định 70/2025/NĐ-CP
								</xsl:if>
								<xsl:if test="LCTDT ='2'">
									Chứng từ điện tử khấu trừ thuế đối với hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số
								</xsl:if>
								<xsl:if test="LCTDT ='3'">
									Biên lai thu thuế, phí, lệ phí không in sẵn mệnh giá theo Nghị định 70/2025/NĐ-CP
								</xsl:if>
								<xsl:if test="LCTDT ='4'">
									Biên lai thu thuế, phí, lệ phí in sẵn mệnh giá theo Nghị định 70/2025/NĐ-CP
								</xsl:if>
								<xsl:if test="LCTDT ='CTT50'">
									Biên lai thu thuế, phí, lệ phí của cơ quan thuế sử dụng khi thu thuế, phí, lệ phí của cá nhân
								</xsl:if>
								<xsl:if test="LCTDT ='6'">
									Biên lai thu thuế, phí, lệ phí đặt in, tự in, điện tử theo Thông tư 303/2016/TT-BTC, Nghị định 51/2010/NĐ- CP
								</xsl:if>
								<xsl:if test="LCTDT ='7'">
									Chứng từ khấu trừ thuế TNCN theo Nghị định 123/2020/NĐ-CP
								</xsl:if>
								<xsl:if test="LCTDT ='8'">
									Chứng từ khấu trừ thuế TNCN theo Nghị định 254/2026/NĐ-CP
								</xsl:if>
							</td>

							<td class="align-l">
								<xsl:if test="$loai ='1'">
									Thông báo của NNT
								</xsl:if>
								<xsl:if test="$loai ='2'">
									Giải trình của NNT theo thông báo của CQT
								</xsl:if>
							</td>
							<td class="align-l"><xsl:value-of select="LDo"/></td>

						</tr>
																					 
						 </xsl:for-each>					 
																		
 			 </table>
			 			 
		 </div>		
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_04_SS_CTDT"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>