<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_03SDDNN_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:77%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:23% ; vertical-align: top;" rowSpan="5" align="top">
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
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:100% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01a]</b> Ngày khai thác sản lượng: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ct01a,'dd/mm/yyyy')"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<div><b>1. Người nộp thuế </b></div>
			
					<b>[04]</b> Tên tổ chức/Họ và tên: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
				<br/>
					<b>[05]</b> Ngày tháng năm sinh (nếu là cá nhân): <xsl:value-of select="ihtkk:stringDatetime($tkchinh/NguoiNopThue/ct05,'dd/mm/yyyy')"/>
				<br/>
				<b>[06]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
				<br/>
				<b>[07]</b> Số CMND/hộ chiếu/CCCD: <xsl:value-of select="$tkchinh/NguoiNopThue/ct07"/>
				<br/>
				<b>[08]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/NguoiNopThue/ct08,'dd/mm/yyyy')"/>   <b>[09]</b> Nơi cấp: <xsl:value-of select="$tkchinh/NguoiNopThue/ct09"/>
				<br/>
				<b>[10]</b> Địa chỉ trụ sở/Địa chỉ cư trú:
				<br/>
				<b>[10.1]</b> Số nhà: <xsl:value-of select="$tkchinh/NguoiNopThue/DiaChi/ct10_1"/>  
					<b>[10.2]</b> Đường/phố: <xsl:value-of select="$tkchinh/NguoiNopThue/DiaChi/ct10_2"/>
					<br/>
				<b>[10.3]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/NguoiNopThue/DiaChi/ct10_3"/> 
				<b>[10.4]</b> Phường/xã/thị trấn: <xsl:value-of select="$tkchinh/NguoiNopThue/DiaChi/ct10_4_ten"/>
				<br/>
				<b>[10.5]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/> 				
				<b>[10.6]</b>  Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>					
				<br/>
				<b>[11]</b> Địa chỉ nhận thông báo thuế: <xsl:value-of select="$tkchinh/NguoiNopThue/ct11"/>	
				<br/>
					<b>[12]</b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>				
				<br/>
				<tr>
					<td><b>2. Đại lý thuế (nếu có)</b></td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<br/><b>[13]</b> Tên tổ chức: 	
					<br/><b>[14]</b> Mã số thuế: 	
					<br/><b>[15]</b>  Hợp đồng đại lý thuế: Số                           
						Ngày:
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="2">
							<b>[13]</b> Tên tổ chức: 
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[14]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[15]</b>  Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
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
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_03SDDNN_TT80">
		<xsl:with-param name="mauTKhai" select="'03/SDDNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với đất trồng cây lâu năm thu hoạch một lần)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            <div><b>3. Thửa đất chịu thuế, loại cây:</b></div>
				<tr>
					     <td> <b>[16]</b> Địa chỉ lô đất trồng cây lâu năm thu hoạch một lần: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct16"/> </td>
				    </tr>
					<br/>
					<b>[16.1]</b> Tổ/thôn: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct16_1"/>  
					<b>[16.2]</b> Phường/xã/thị trấn: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct16_2_ten"/> 
					<br/>
					<b>[16.3]</b>  Quận/huyện: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct16_3_ten"/>  
					<b>[16.4]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct16_4_ten"/>
					<br/>
					<b>[17]</b> Số thửa: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct17"/>   
					<b>[18]</b> Tờ bản đồ số: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct18"/>
					<br/>
					<b>[19]</b> Diện tích lô đất trồng cây lâu năm thu hoạch một lần (ha): <xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuaDatChiuThue/ct19)"/>
					<br/>
					<b>[20]</b> Loại cây lâu năm thu hoạch một lần <i>(ghi tên loại cây)</i>: <xsl:value-of select="$tkchinh/ThuaDatChiuThue/ct20"/> 
					<br/>
					<b>[21]</b> Thời điểm bắt đầu sử dụng đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThuaDatChiuThue/ct21,'dd/mm/yyyy')"/> 
					<br/>
					<b>[22]</b> Thời điểm thay đổi diện tích đất: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThuaDatChiuThue/ct22,'dd/mm/yyyy')"/>
			<div><b>4. Tính thuế:</b></div>
			<table class="ttinnnt_table">
					<tr>
					     <td> <b>[23]</b> Diện tích đất khai thác cây lâu năm thu hoạch một lần (ha):                           <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct23)"/> </b></td>
				    </tr>	
				    <tr>
					     <td> <b>[24]</b> Sản lượng khai thác cây lâu năm thu hoạch một lần (tấn/ha hoặc m3/ha):      <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct24)"/></b> </td>
				    </tr>	
				    <tr>
					     <td> <b>[25]</b> Giá bán một đơn vị sản phẩm tại nơi khai thác (đồng/ tấn hoặc đồng/m3):     <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct25)"/></b> </td>
				    </tr>	
				    <tr>
					     <td> <b>[26]</b> Giá trị sản lượng khai thác [26] = [23] x [24] x [25]:                                       <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct26)"/></b> </td>
				    </tr>	
				    <tr>
					     <td> <b>[26a]</b> Thuế sử dụng đất nông nghiệp phải nộp trước miễn giảm [26a]=[26]*4%:   <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct26a)"/></b> đồng</td>
				    </tr>	
				    <tr>
					     <td> <b>[27]</b> Thuế sử dụng đất nông nghiệp được miễn, giảm (nếu có):                               <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct27)"/></b> đồng</td>
				    </tr>	
				    <tr>
					     <td> <b>[28]</b> Thuế sử dụng đất nông nghiệp phải nộp [28] = ([26] x 4%) - [27]:                  <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/TinhThue/ct28)"/></b> đồng</td>
				    </tr>	
			</table>
				
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>