<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_02GTGT_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c"><b>[01a]</b> Mã hồ sơ khai dự án đầu tư: <xsl:value-of select="$tkchinh/Header/ct01a"/> </td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01b]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X]       <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ]       <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table>
				<tr>
					<td colspan="2">
						<b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[05] </b>Mã số thuế: 
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="2"><b>[06]</b> Tên dự án đầu tư:  <xsl:value-of select="$tkchinh/Header/ct06"/> </td>
				</tr>
			</table>
			<table class="tkhai_table" width="100%">
						<tr>
							<td class="align-c"><b>Địa chỉ thực hiện dự án đầu tư</b></td>
							<td class="align-c"><b>Xã/phường/đặc khu</b></td>
							<td class="align-c"><b>Tỉnh/thành phố</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>[07]</b></td>
							<td class="align-c"><b>[08]</b></td>
							<td class="align-c"><b>[10]</b></td>
						</tr>						
						<xsl:for-each select="$tkchinh/Header/DsDiaChi/CTietDsDiaChi">															
							<tr>
								<td class="align-l"><xsl:value-of select="ct07"/></td>							
								<td class="align-l"><xsl:value-of select="ct08_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct10_ten"/></td>
							</tr>														 
						</xsl:for-each>
			</table>
			<table style="padding-top: 6pt">
				<tr>
					<td colspan="2"><b>[11]</b> Văn bản phê duyệt dự án đầu tư: Số: <xsl:value-of select="$tkchinh/Header/VBPheDuyetDuAnDauTu/so"/>   
					ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/VBPheDuyetDuAnDauTu/ngay,'dd/mm/yyyy')"/>  
					của: <xsl:value-of select="$tkchinh/Header/VBPheDuyetDuAnDauTu/cua"/>
					 </td>
				</tr>
				<tr>
					<td colspan="2"><b>[12]</b> Tên chủ dự án đầu tư:  <xsl:value-of select="$tkchinh/Header/tenChuDuAnDauTu"/> 
					 </td>
				</tr>
				<tr>
					<td colspan="2"><b>[13] </b>Mã số thuế:  <xsl:value-of select="$tkchinh/Header/maSoThueDuAnDauTu"/> 
					 </td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="2">
							
							<b>[14]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): 
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[15] </b>Mã số thuế: 
						</td>
					</tr>
					
					<tr>
						<td>
							<b>[16] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số          
                        Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="2">
							<br/>
							<b>[14] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[15] </b>Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					
					<tr>
						<td>
							<b>[16] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_giamthue_NQ43">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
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
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
		<!-- <tr>
	                <td><i><b><u>Ghi chú:</u></b>Doanh nghiệp xổ số, bảo hiểm, bán hàng đa cấp kê khai toàn bộ cá nhân có phát sinh doanh thu trong năm tính thuế, không phân biệt có phát sinh khấu trừ thuế hay không phát sinh khấu trừ thuế</i></td>
					
				</tr> -->
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_02GTGT_TT80">
		<xsl:with-param name="mauTKhai" select="'02/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với người nộp thuế tính thuế theo phương pháp khấu trừ có dự án đầu tư thuộc trường hợp được hoàn thuế và có nhu cầu hoàn thuế)'"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<br/>
		<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
					<table class="tkhai_table">
                            <tr>
							  <td class="align-c"><b>STT</b></td>
							  <td class="align-c"><b>Chỉ tiêu</b></td>
							  <td class="align-c" colspan="2"><b>Giá trị hàng hóa dịch vụ (chưa có thuế giá trị gia tăng)</b></td>
						   	  <td class="align-c" colspan="2"><b>Thuế giá trị gia tăng</b></td>
    					    </tr>
							<tr>
							   <td class="align-c"><b>1</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng chưa được hoàn kỳ trước chuyển sang</b></td>
							   <td class="align-c"><b>[21]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>2</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng đầu vào của dự án đầu tư nhận bàn giao</b></td>
							   <td class="align-c"><b>[21a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21a)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>3</b></td>
							   <td colspan="5"><b>Kê khai thuế giá trị gia tăng đầu vào của dự án đầu tư</b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>3.1</b></td>
							   <td class="align-l"><b>Hàng hoá, dịch vụ mua vào trong kỳ </b></td>
							   <td class="align-c"><b>[22]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVMuaVaoTrongKy/ct22)"/></td>
							   <td class="align-c"><b>[23]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVMuaVaoTrongKy/ct23)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"/>
							   <td class="align-l">Trong đó: hàng hóa, dịch vụ nhập khẩu</td>
							   <td class="align-c"><b>[22a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TrongDo/ct22a)"/></td>
							   <td class="align-c"><b>[23a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TrongDo/ct23a)"/></td>
							 </tr> 							 
							 <tr>
							   <td class="align-c"><b>3.2</b></td>
							   <td colspan="5"><b>Điều chỉnh giá trị và thuế giá trị gia tăng của hàng hóa, dịch vụ mua vào các kỳ trước</b></td>
							 </tr>  
							 <tr>
							   <td class="align-c">a</td>
							   <td class="align-l">Điều chỉnh tăng</td>
							   <td class="align-c"><b>[24]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhTangGTGTCacKyTruoc/ct24)"/></td>
							   <td class="align-c"><b>[25]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhTangGTGTCacKyTruoc/ct25)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">b</td>
							   <td class="align-l">Điều chỉnh giảm</td>
							   <td class="align-c"><b>[26]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhGiamGTGTCacKyTruoc/ct26)"/></td>
							   <td class="align-c"><b>[27]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhGiamGTGTCacKyTruoc/ct27)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>4</b></td>
							   <td colspan="3"><b>Tổng số thuế giá trị gia tăng đầu vào của hàng hóa, dịch vụ mua vào ([28]=[21]+[21a]+[23]+[25]-[27])</b></td>
							   <td class="align-c"><b>[28]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>5</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng mua vào của dự án đầu tư bù trừ với thuế giá trị gia tăng phải nộp của hoạt động sản xuất kinh doanh cùng kỳ tính thuế ([28a]≤[28])</b></td>
							   <td class="align-c"><b>[28a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28a)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>6</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng mua vào của dự án đầu tư bù trừ với thuế giá trị gia tăng phải nộp của hoạt động sản xuất kinh doanh cùng kỳ tính thuế của chủ đầu tư (trường hợp người nộp thuế được chủ đầu tư giao quản lý dự án đầu tư; ([28b]≤[28]-[28a])</b></td>
							   <td class="align-c"><b>[28b]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28b)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>7</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng đầu vào chưa được hoàn đến kỳ tính thuế của dự án đầu tư ([29]=[28]-[28a]-[28b])</b></td>
								<td class="align-c"><b>[29]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
							 </tr>   
							 <tr>
							   <td class="align-c"><b>8</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng đề nghị hoàn ([30]≤[29])</b></td>
							   <td class="align-c"><b>[30]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
							 </tr>
							 <tr>
							   <td class="align-c"><b>9</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng đầu vào của dự án đầu tư chưa được hoàn bàn giao trong kỳ ([31]≤[29]-[30])</b></td>
							   <td class="align-c"><b>[31]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
							 </tr>  
							 							   
							 <tr>
							   <td class="align-c"><b>10</b></td>
							   <td colspan="3"><b>Thuế giá trị gia tăng đầu vào của dự án đầu tư chưa được hoàn chuyển kỳ sau ([32]=[29]-[30]-[31])</b></td>
							   <td class="align-c"><b>[32]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
							 </tr>  
						   </table>
	   </div>
       </div>	
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_giamthue_NQ43"/>

<div id="sigDiv"/>
</td>
</tr>
</table>		
	</xsl:template>	
</xsl:stylesheet>