<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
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
	</xsl:template><xsl:template name="tkhaiHeader_01_BDS_TT50">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				
			<tr>
				<td class="align-c">
					<b>[01]</b> Kỳ tính thuế:
					<xsl:if test="$kieuKy='N'">
						<xsl:if test="substring($kyKKhai,1,1) = '1'">
							[01a] 6 tháng đầu năm <xsl:value-of select="substring($kyKKhai,3,4)"/> (Từ tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuThang"/> đến tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenThang"/>)
						</xsl:if>	
						<xsl:if test="substring($kyKKhai,1,1) = '2'">
							[01b] 6 tháng cuối năm <xsl:value-of select="substring($kyKKhai,3,4)"/> (Từ tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuThang"/> đến tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenThang"/>)
						</xsl:if>
					</xsl:if>
					<xsl:if test="$kieuKy='Y'"> [01c] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						
					</xsl:if>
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
			<div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
						   <xsl:if test="$tkchinh/Header/doanhThuDuoiNguong='true' or $tkchinh/Header/doanhThuDuoiNguong='1'">
							
								<input type="checkbox" id="doanhThuDuoiNguong" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
									</xsl:if>
									<xsl:if test="$tkchinh/Header/doanhThuDuoiNguong='false'or $tkchinh/Header/doanhThuDuoiNguong='0' ">
														<input type="checkbox" id="doanhThuDuoiNguong" value="" class="cbt-ct12" disabled="disabled"/>
													</xsl:if>
								<label> Cá nhân cho thuê bất động sản thông báo doanh thu năm từ 01 tỷ đồng trở xuống
								</label>  
						
						
				</div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
						   <xsl:if test="$tkchinh/Header/doanhThuTrenNguong='true' or $tkchinh/Header/doanhThuTrenNguong='1'">
							
								<input type="checkbox" id="doanhThuTrenNguong" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
									</xsl:if>
									<xsl:if test="$tkchinh/Header/doanhThuTrenNguong='false'or $tkchinh/Header/doanhThuTrenNguong='0' ">
														<input type="checkbox" id="doanhThuTrenNguong" value="" class="cbt-ct12" disabled="disabled"/>
													</xsl:if>
								<label> Cá nhân cho thuê bất động sản có doanh thu năm trên 01 tỷ đồng
								</label>  
						
						
				</div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
						   <xsl:if test="$tkchinh/Header/dieuChinhToKhai='true' or $tkchinh/Header/dieuChinhToKhai='1'">
							
								<input type="checkbox" id="dieuChinhToKhai" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
									</xsl:if>
									<xsl:if test="$tkchinh/Header/dieuChinhToKhai='false'or $tkchinh/Header/dieuChinhToKhai='0' ">
														<input type="checkbox" id="dieuChinhToKhai" value="" class="cbt-ct12" disabled="disabled"/>
													</xsl:if>
								<label> Cho phép điều chỉnh, bổ sung các tờ khai cùng kỳ đã kê khai theo Thông tư số 40/2021/TT-BTC, Thông tư số 18/2026/TT-BTC
								</label>  
						
						
				</div>
		</div>
			
				<br/>
			<table class="ttinnnt_table" width="100%">
						
				<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[05] </b>Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[06] Số tài khoản ngân hàng/Số hiệu ví điện tử: <xsl:value-of select="$tkchinh/Header/stk"/></b>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[06.1] </b>Tên chủ tài khoản: 
									<xsl:value-of select="$tkchinh/Header/tenTKNH"/>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[06.2] </b>Mở tại tổ chức cung ứng dịch vụ thanh toán/Tổ chức cung ứng dịch vụ trung gian thanh toán: 
									<xsl:value-of select="$tkchinh/Header/tenNH"/>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[07] Mã địa điểm kinh doanh nơi nộp tờ khai: </b>
									<xsl:value-of select="$tkchinh/Header/ct06_ma"/>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[07.1] </b>Số nhà, đường phố/xóm/ấp/thôn:  
									<xsl:value-of select="$tkchinh/Header/ct06_1_diaChi"/>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[07.2] </b>Xã/phường/đặc khu:  
									<xsl:value-of select="$tkchinh/Header/ct06_2_ten"/>
								</td>
				</tr>
				<tr>
								<td colspan="3">
									<b>[07.3] </b>Tỉnh/Thành phố:
									<xsl:value-of select="$tkchinh/Header/ct06_3_ten"/>
								</td>
				</tr>
				<tr>
					<td>
						<b>[08] Tổ chức/cá nhân khai, nộp thuế thay theo ủy quyền (nếu có): </b> 
                            <xsl:value-of select="$tkchinh/Header/ct07_ten"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08.1]</b> Mã số thuế  
                            <xsl:value-of select="$tkchinh/Header/ct07_1_ma"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08.2]</b> Văn bản ủy quyền (nếu có): Số   
                            <xsl:value-of select="$tkchinh/Header/ct07_2_so"/>
					
						ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct07_2_ngay,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct07_2_ngay,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct07_2_ngay,'yyyy')"/>
                            
					</td>
				</tr>					
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										
										<b>[09] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[09.1] </b>Mã số thuế:
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								
								
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										
										<b>[09] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[09.1] </b>Mã số thuế:
									</td>
								</tr>
							</xsl:if>
			</table>
						<br/>
					
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_BDS_TT50">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
 
	<div class="footer_div">
	<table style="width:100%">
			<tr>
				<td width="35%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td width="65%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
				<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Ký, ghi rõ họ tên/ Ký điện tử)</i>
				</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
				<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				<td/>
				<td class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
	</div>
	<tr>
	                <td><i><b><u>Ghi chú:</u></b></i></td>
					<br/>
					- Chỉ tiêu [06], [06.1], [06.2]: khai một lần khi cá nhân chưa gửi Thông báo số tài khoản/số hiệu ví điện tử với cơ quan thuế hoặc hợp đồng cho thuê bất động sản chưa có thông tin số tài khoản/số hiệu ví điện tử.
					<br/>
					- Chỉ tiêu [08]: Tổ chức, cá nhân khai thuế thay, nộp thuế thay cho cá nhân ủy quyền theo quy định của pháp luật dân sự (không bao gồm trường hợp tổ chức là bên đi thuê khai thuế thay, nộp thuế thay cho cá nhân).
					<br/>
					-  Cá nhân có nhiều bất động sản cho thuê trên cùng địa bàn một tỉnh, thành phố hoặc khác tỉnh, thành phố, thực hiện khai thuế tổng hợp chung cho các bất động sản trên một (01) hồ sơ khai thuế và lựa chọn một (01) cơ quan thuế nơi có bất động sản cho thuê để nộp hồ sơ khai thuế (trừ trường hợp tổ chức là bên đi thuê khai thuế thay, nộp thuế thay). Cá nhân thực hiện kê khai doanh thu, số thuế giá trị gia tăng, thuế thu nhập cá nhân phải nộp và nộp thuế theo từng địa điểm nơi có bất động sản cho thuê.  	
				</tr>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 50/2026/TT-BTC ngày 13/5/2026 của Bộ trưởng Bộ Tài chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_BDS_TT50">
		<xsl:with-param name="mauTKhai" select="'01/BĐS'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân có hoạt động cho thuê bất động sản trừ hoạt động kinh doanh lưu trú trực tiếp khai thuế với cơ quan thuế)'"/>
	 </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
			<div class="align-l"><b>A. KÊ KHAI THÔNG TIN TÍNH THUẾ</b></div>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Số tiền</b></td>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Tổng doanh thu phát sinh trong kỳ</td>
										<td class="align-c">[09]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct09)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Doanh thu tính thuế TNCN được trừ</td>
										<td class="align-c">[10]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct10)"/></td>
									</tr>
									<tr>
										<td class="align-c">3</td>
										<td>Tổng số thuế GTGT phải nộp [11] = [09] x5%</td>
										<td class="align-c">[11]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct11)"/></td>
									</tr>
									<tr>
										<td class="align-c">4</td>
										<td>Tổng số thuế TNCN phát sinh trong kỳ [12]= ([09] – [10]) x 5%</td>
										<td class="align-c">[12]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct12)"/></td>
									</tr>
									<tr>
										<td class="align-c">5</td>
										<td>Tiền phạt, bồi thường mà bên cho thuê nhận được theo thỏa thuận tại hợp đồng (nếu có)</td>
										<td class="align-c">[13]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct13)"/></td>
									</tr>
									<tr>
										<td class="align-c">6</td>
										<td>Tổng số thuế TNCN phải nộp từ nhận tiền phạt, bồi thường (nếu có) [14] = [13] x 5%</td>
										<td class="align-c">[14]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct14)"/></td>
									</tr>
									<tr>
										<td class="align-c">7</td>
										<td>Tổng số thuế TNCN phải nộp [15]=[12]+[14]</td>
										<td class="align-c">[15]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct15)"/></td>
									</tr>
									<tr>
										<td class="align-c">8</td>
										<td>Số thuế TNCN được miễn</td>
										<td class="align-c">[16]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct16)"/></td>
									</tr>
									<tr>
										<td class="align-c">9</td>
										<td>Số thuế TNCN còn phải nộp</td>
										<td class="align-c">[17]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct17)"/></td>
									</tr>
									<tr>
										<td class="align-c">10</td>
										<td>Tổng số thuế còn phải nộp [18]=[11]+[17]</td>
										<td class="align-c">[18]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct18)"/></td>
									</tr>
									</table>
				<br/>
				<div><i>(TNCN: Thu nhập cá nhân; GTGT: Giá trị gia tăng)</i></div>
				<div class="align-l"><b>B. HỖ TRỢ THÔNG TIN NỘP THUẾ</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Mã địa điểm kinh doanh</b></td>
						<td class="align-c"><b>Nội dung các khoản nộp NSNN</b></td>
						<td class="align-c"><b>Số tiền</b></td>
						<td class="align-c"><b>Chương</b></td>
						<td class="align-c"><b>Tiểu mục</b></td>
						<td class="align-c"><b>Mã địa bàn hành chính </b></td>
						<td class="align-c"><b>Cơ quan thu</b></td>
						<td class="align-c"><b>Cơ quan thuế</b></td>
						<td class="align-c"><b>Hạn nộp thuế</b></td>
						
					</tr>
					<tr>
							<td class="align-c"><b>[19]</b></td>
							<td class="align-c"><b>[20]</b></td>
							<td class="align-c"><b>[21]</b></td>
							<td class="align-c"><b>[22]</b></td>
							<td class="align-c"><b>[23]</b></td>
							<td class="align-c"><b>[24]</b></td>
							<td class="align-c"><b>[25]</b></td>
							<td class="align-c"><b>[26]</b></td>
							<td class="align-c"><b>[27]</b></td>
							<td class="align-c"><b>[28]</b></td>
							
						</tr>
					<xsl:for-each select="$tkchinh/HoTroThongTinNopThue/ChiTietThongTinNopTHue">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-c"><xsl:value-of select="ct20_ma"/></td>
							<td class="align-c"><xsl:value-of select="ct21_ten"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct22)"/></td>
							<td class="align-c"><xsl:value-of select="ct23_ma"/></td>
							<td class="align-c"><xsl:value-of select="ct24_ma"/></td>
							<td class="align-c"><xsl:value-of select="ct25_maDBHC"/>-<xsl:value-of select="ct25_tenDBHC"/></td>
							<td class="align-c"><xsl:value-of select="ct26_maCQThu"/>-<xsl:value-of select="ct26_tenCQThu"/></td>
							<td class="align-c"><xsl:value-of select="ct27_maCQThue"/>-<xsl:value-of select="ct27_tenCQThue"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct28,'dd/mm/yyyy')"/></td>
						</tr>
					</xsl:for-each>
					<tr>
						
						<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
						<td class="align-r"><b>   <xsl:value-of select="ihtkk:formatNumber($tkchinh/HoTroThongTinNopThue/tong_sotienCT29)"/></b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>						
					</tr>
				</table>

				<div class="align-l"><b><i><u>Người nộp thuế còn được tiếp tục trừ <xsl:value-of select="ihtkk:formatNumber($tkchinh/soTienTruKyTiep)"/> đồng vào doanh thu tính thuế TNCN của kỳ tiếp theo.</u></i></b></div>
				<div style="padding-top: 6pt">          Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</div>
		<br/>
				
		<xsl:call-template name="tkhaiFooter_01_BDS_TT50"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		<table style="page-break-inside: avoid;width:100%"/>	
					</xsl:template>	

</xsl:stylesheet>