<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếễọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_01_TEM">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
		<table class="ttinnnt_table">
				<tr>
					
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------
						<br/>
					
						
					
					</td>
					<td style="width:15% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				
				
				<tr>
					<td class="tentkhai">
					<br/>		
		
						TỜ KHAI <br/><xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				
				<tr>
									<td class="align-c">
										<input type="checkbox" disabled="disabled">
											<xsl:if test="$tkchinh/Header/dangKyMoi='true' or $tkchinh/Header/dangKyMoi='1' ">
												<xsl:attribute name="checked">checked</xsl:attribute>
											</xsl:if>
										</input>
											Đăng ký mới
									</td>
								</tr>

								<tr>
									<td class="align-c">
										<input type="checkbox" disabled="disabled">
											<xsl:if test="$tkchinh/Header/thayDoiThongTin='true' or $tkchinh/Header/thayDoiThongTin='1'">
												<xsl:attribute name="checked">checked</xsl:attribute>
											</xsl:if>
										</input>
											Thay đổi thông tin
									</td>
								</tr>
				<!--<tr>
					<td class="align-c" colspan="4"> [01] Trường hợp hoàn thuế trước, kiểm tra sau [<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct01_1='true'">x</xsl:if>] <br/>     Trường hợp kiểm tra trước, hoàn thuế sau  [<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct01_2='true'">x</xsl:if>]
						
					</td>
				</tr>-->
				
			</table>
			
						<br/>
						<table class="ttinnnt_table" width="100%">
						
							<tr>
								<td>        
									Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td>        
									Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<tr>
								<td>        
									Cơ quan thuế quản lý: 
									<xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/>
								</td>
							</tr>							
							<tr>
								<td>        
									Người liên hệ: 
									<xsl:value-of select="$tkchinh/Header/nguoilLienHe"/>
								</td>
							</tr>
							<tr>
								<td>        
									Địa chỉ liên hệ: 
									<xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, 
									<xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>, 
									<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr> 
							<tr>
								<td>        
									Địa chỉ thư điện tử: 
                                    <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr>
							<tr>
								<td>        
									Điện thoại liên hệ: 
                                    <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
								</td>
							</tr>
							
							
						</table>
					
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_TEM_TT23">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>        Chúng tôi cam kết hoàn toàn chịu trách nhiệm trước pháp luật về tính chính xác, trung thực của nội dung nêu trên và thực hiện theo đúng quy định của pháp luật./. </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i><xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
		</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="25%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký số, chữ ký điện tử của người nộp thuế)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
     
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		 <xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 93/2026/TT-BTC ngày 01/07/2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_01_TEM">
		<xsl:with-param name="mauTKhai" select="'01/TEM'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<br/>
			
					<xsl:if test="$tkchinh/temDienTuRuou='true' or $tkchinh/temDienTuRuou='1'">	
							
					<table>													
							  					  						  
							 
							  <tr>
								<td>
								        Theo Thông tư số <xsl:value-of select="$tkchinh/soThongTu"/> 
								
								ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThongTu,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThongTu,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThongTu,'yyyy')"/>
								của Bộ Tài chính, chúng tôi thuộc đối tượng sử dụng tem điện tử. Chúng tôi đăng ký/thay đổi thông tin đã đăng ký với cơ quan thuế về việc sử dụng tem điện tử như sau:
								</td>
							  </tr>
							   <tr>
								<td>        
								- Áp dụng tem điện tử:
								</td>
							  </tr>
							   <tr>
									<td>        
										<input type="checkbox" disabled="disabled">											
												<xsl:attribute name="checked">checked</xsl:attribute>											
										</input>
											Tem điện tử rượu.
									</td>
								</tr>

								<tr>
									<td>        
										<input type="checkbox" disabled="disabled"/>
											Tem điện tử thuốc lá.
									</td>
								</tr>
							 					 
					</table>
				</xsl:if>
			<xsl:if test="$tkchinh/temDienTuThuocLa='true' or $tkchinh/temDienTuThuocLa='1' ">						
							
					<table>	
							 
							 
								<tr>
							   <td class="align-l">        Căn cứ Giấy phép sản xuất sản phẩm thuốc lá số <xsl:value-of select="$tkchinh/soGiayPhepSX"/>
							   do <xsl:value-of select="$tkchinh/noiCapGiayPhep"/>
							   cấp ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayGiayPhepSX,'dd/mm/yyyy')"/>
							   (đính kèm theo Tờ khai này), trong đó có quy định:
							   </td>
							   
							  </tr>							  						  
							  <tr>
								<td>        
								- Sản lượng thuốc lá được phép sản xuất để tiêu thụ trong nước là: <xsl:value-of select="ihtkk:formatNumber($tkchinh/sanLuong)"/>
								</td>
							  </tr>
							   <tr>
								<td>        
								- Thời hạn được phép sản xuất là: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/thoiHan,'dd/mm/yyyy')"/>
								</td>
							  </tr>
							  <tr>
								<td>
								        Theo Thông tư số <xsl:value-of select="$tkchinh/soThongTu"/> 
								
								ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThongTu,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThongTu,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThongTu,'yyyy')"/>
								của Bộ Tài chính, chúng tôi thuộc đối tượng sử dụng tem điện tử. Chúng tôi đăng ký/thay đổi thông tin đã đăng ký với cơ quan thuế về việc sử dụng tem điện tử như sau:
								</td>
							  </tr>
							   <tr>
								<td>        
								- Áp dụng tem điện tử:
								</td>
							  </tr>
							   <tr>
									<td>         
										<input type="checkbox" disabled="disabled"/>
											Tem điện tử rượu.
									</td>
								</tr>

								<tr>
									<td>         
										<input type="checkbox" disabled="disabled">											
												<xsl:attribute name="checked">checked</xsl:attribute>											
										</input>
											Tem điện tử thuốc lá.
									</td>
								</tr>
							 					 
					</table>
			</xsl:if>
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_01_TEM_TT23"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>