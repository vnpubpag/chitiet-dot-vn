<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_04_SS_HDDT">
		<xsl:param name="MSo"/>
		<xsl:param name="TenToKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>  
		<xsl:variable name="dltb" select="TBao/DLTBao"/>
		<div class="header_div">
			<table class="ttinnnt_table">			
			<tr>
			<td style="width:1%;text-align:center"/>
				<td style="vertical-align: top;" align="top">
						<div style="width:250px" class="bieu_mau_div">
							<div>Mẫu số: <b>
								<xsl:value-of select="$MSo"/> 	</b> <br/>
						<span style="font-size:9pt;">
							(<xsl:value-of select="$moTaBieuMau"/>)
						</span>
                    </div>
						</div>
				</td>
			</tr>

			
			<tr>
					<td style="width:90%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
           
            </tr>
				
				<tr>
					<td class="tentkhai">
						<!-- <xsl:value-of select="translate($dltb/Ten,$smallcase,$uppercase)"/> -->
						<xsl:value-of select="$TenToKhai"/>
					</td>
				</tr>
				
				<tr>
					<td class="align-c">Kính gửi: <xsl:value-of select="$dltb/TCQT"/></td>
				</tr>
				
			</table>
			
			<table class="ttinnnt_table">
			
			    <tr>
					<td>
						Tên người nộp thuế: <xsl:value-of select="$dltb/TNNT"/>  
					</td>
				</tr>
				<tr>
					<td colspan="3">
						Mã số thuế:  <xsl:value-of select="$dltb/MST"/> 
					</td>
				</tr>
				<tr>
					<td>
						Người nộp thuế thông báo về việc hóa đơn điện tử đã lập sai như sau: 
					</td>
				</tr>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_04_SS_HDDT">
	<xsl:variable name="ntbao" select="TBao/DLTBao"/>
	<br/><span style="font-weight: bold; font-style: italic;"> Ghi chú: </span>
	<br/><span>(2): Mã CQT cấp đối với hóa đơn có mã của CQT, hóa đơn không có mã của CQT để trống. </span>
	<br/><span>(8): Trường hợp HĐĐT đã lập sai và người bán thực hiện Thông báo </span>
	<br/><span> Trường hợp CQT thông báo NNT giải trình </span>
	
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

				<td colspan="1" width="30%" class="align-c">
				<b>NGƯỜI MUA</b>
				<br/>
				<i>(Chữ ký số của người mua nếu có)</i>
					<!-- <xsl:value-of select="$kskthue/TDLThue"/> -->
					 <br/>
				</td>
				<td width="25%">
					<br/> <br/>
					
				</td>
		
				<td width="100%" class="align-c">
				<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI ĐIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				<br/>
				<i>(Chữ ký số, chữ ký điện tử của người nộp thuế)</i>
				</td>
				
			</tr>
		<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				</td>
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
	<xsl:variable name="ndtkhaihddt" select="TBao/DLTBao/DSHDon"/>
		<xsl:variable name="loai" select="TBao/DLTBao/Loai"/>
		<xsl:variable name="loaihd" select="TBao/DLTBao/DSHDon/HDon/LADHDDT"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:call-template name="tkhaiHeader_04_SS_HDDT">
			<xsl:with-param name="MSo" select="'04/SS-HĐĐT'"/>
			<xsl:with-param name="TenToKhai" select="'THÔNG BÁO HÓA ĐƠN ĐIỆN TỬ ĐÃ LẬP SAI'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
									
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Mã CQT cấp</b></td>
						   <td class="align-c"><b>Ký hiệu mẫu hóa đơn</b></td>
						   <td class="align-c"><b>Ký hiệu hóa đơn</b></td>
						   <td class="align-c"><b>Số hóa đơn điện tử</b></td>
						   <td class="align-c"><b>Ngày lập hóa đơn</b></td>
						   <td class="align-c"><b>Loại hóa đơn điện tử</b></td>		
						   <td class="align-c"><b>Thông báo/Giải trình</b></td>	
						   <td class="align-c">
							<xsl:if test="$loai='1'">
									<b>Lý do</b>
								</xsl:if>
								<xsl:if test="$loai ='2'">
									<b>Lý do/Thông báo của CQT</b>
								</xsl:if>
						   
						   </td>						   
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
						   <td class="align-c">(9)</td>										   
						 </tr>	
						 						 						 
						 <xsl:for-each select="$ndtkhaihddt/HDon">
								 <xsl:variable name="currentRows" select="position()"/>					
         												
								<tr>
<!--							<td class="align-c"><xsl:value-of select="$currentRows" /></td>-->
							<td class="align-c"><xsl:value-of select="STT"/></td>
							<td class="align-l"><xsl:value-of select="MCCQT"/></td>
							<td class="align-l"><xsl:value-of select="KHMSHDon"/></td>
							<td class="align-l"><xsl:value-of select="KHHDon"/></td>
							<td class="align-l"><xsl:value-of select="SHDon"/></td>
							<td class="align-l"><xsl:value-of select="Ngay"/></td>							
							<td class="align-l">
								<xsl:if test="$loaihd='1'">
									Hóa đơn điện tử theo Nghị định 123/2020/NĐ-CP, Nghị định 70/2025/NĐ-CP
								</xsl:if>
								<xsl:if test="$loaihd='2'">
									Hóa đơn điện tử có mã xác thực của cơ quan thuế theo Quyết định số 1209/QĐ-BTC ngày 23 tháng 6 năm 2015 và Quyết định số 2660/QĐ-BTC ngày 14 tháng 12 năm 2016 của Bộ Tài chính (Hóa đơn có mã xác thực của CQT theo Nghị định số 51/2010/NĐ-CP và Nghị định số 04/2014/NĐ-CP)
								</xsl:if>
								<xsl:if test="$loaihd='3'">
									Các loại hóa đơn theo Nghị định số 51/2010/NĐ-CP và Nghị định số 04/2014/NĐ-CP (Trừ hóa đơn điện tử có mã xác thực của cơ quan thuế theo Quyết định số 1209/QĐ-BTC và Quyết định số 2660/QĐ-BTC)
								</xsl:if>
							</td>
							
							<td class="align-l">
							
								<xsl:if test="$loai='1'">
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
		<xsl:call-template name="tkhaiFooter_04_SS_HDDT"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>